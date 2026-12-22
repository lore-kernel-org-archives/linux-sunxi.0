Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932181;
	b=zYCT2UoAx3/z0HBURbrICCvGmvo3C2oIt0e6K8jYKs4+/hQAet42fzjw7mvTdAWwEU/S
	 6G6Q8aCPsGE7NKn2j4OjuARoOUZQT3Ul2DDWYdenkZAdOFS2swuPNP4lq3UKlbbmSwS0F
	 u48F089kP+UpPtosY45+GWffUBHmJym9iaaMyCsmhATb27I8KQ26AmCQNMPLN2062ms0g
	 NznokhT/B3SVNwr9P7QQoCqU2Ub03RpXblGC+SVpY+tAOU2JDXYK14KN7FO2jQhbZ9wjQ
	 0GN77B6WNGtfmciDYFKVHZc0dA67WGhZWPf3h9Oul/7XVBxrw7JLDCzTFeib5FrWeyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932181;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=SBymr03IY48n8j5Ll9CSgRyF4xSoe8EGbBl6J9hSR1g=;
	b=RvaUoc+OnDCzQVjpINLURzZveeJ+0FilQ32qHdPpwLZsfPJ4nC75Ly03mLU6pbBJUzgr
	 M6bHWkIUrWuwIZmIddACJlVEXGhj3j7MiwuPbQ5B0xcZ0UF7weRYBffq0iXJK2oWv3Bvx
	 ZasP5MgDPfAzvPwfSiUTB3WZjcd6oeI9ZzsoiiXrnhXmDgq7ZuEst9pz5DCT/7Vwcv0pl
	 txHlp+/iFyx5P4RqTUHVkqHImhYqfQWBk0lAVKPCAOby33dC1dAYxYBny/ph1/k7pchSo
	 MXGRwpj/Cd+xc8ky2CQ8kJA1hmD4c3Rp2OdtYIN56+HjJoviposJgs+SPiPzoTshg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68C7606A334
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 09:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68C7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfuZn-000000004zd-15pb;
	Tue, 22 Dec 2026 09:36:05 +0000
Date: Tue, 22 Dec 2026 09:36:02 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ryan Walklin <ryan@testtoast.com>,
	Andre Przywara <andre.przywara@arm.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: stable@vger.kernel.org, Marcus Cooper <codekipper@gmail.com>,
	Philippe Simons <simons.philippe@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH v2 0/2] clk/ASoC: sunxi: fix H616 audio PLL and codec clock
 rates
Message-ID: <cover.1797902264.git.daniel@makrotopia.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The H616 CCU reports the audio PLL at half its real frequency since its
sigma-delta table was added, and the H616 codec support was tuned on
top of that, so the two errors cancel for the analogue codec. Other
users of the audio PLL run at the wrong rate: sun4i-spdif plays at
twice the requested rate once the codec has moved the PLL to its
sigma-delta setting, and an I2S driver for the Audio Hub that asks for
24.576 MHz gets 49.152 MHz.

Patch 1 corrects the CCU rates, patch 2 doubles the module clock the
H616 codec requests. Either patch alone makes the codec play at the
wrong speed, so the two must be applied and backported together. I
suggest the series goes through the sunxi clk tree with an ack from
Mark for patch 2; taking it through ASoC with an ack for patch 1 works
just as well.

Tool use: the root cause analysis, the patches and the text of the
mails were produced with an AI coding assistant (Claude Code) during a
longer session, which was asked to bring up HDMI audio on an H618 TV
box, then to find out why the analogue codec played at half speed after
the CCU correction, and to prepare this fix. It measured the PLL, the
module clock and the DAC drain rate on the hardware with devmem and the
AC_DAC_CNT counter, and checked them against the PLL formula of the
H616 manual and against the vendor-derived H616 codec driver carried by
Armbian, which requests twice the table rate. Pitch and channel order
were checked by ear. The v2 split and texts were prepared the same way;
the code is unchanged from v1, and the measurements in the notes of the
patches are those of v1.

Changes since v1:
- Split into a clk patch and an ASoC patch, as requested by Jernej
  Skrabec.

Link to v1:
https://lore.kernel.org/all/cover.1795815223.git.daniel@makrotopia.org/

Daniel Golle (2):
  clk: sunxi-ng: h616: Fix the audio PLL sigma-delta rates
  ASoC: sunxi: sun4i-codec: Double the H616 module clock rate

 drivers/clk/sunxi-ng/ccu-sun50i-h616.c | 4 ++--
 sound/soc/sunxi/sun4i-codec.c          | 8 ++++++++
 2 files changed, 10 insertions(+), 2 deletions(-)


base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
-- 
2.56.1
