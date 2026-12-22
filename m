Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932181;
	b=EI+K5g6h4I7nXd1Qu/xD2+40PjvUXf8+rCtB8PeyZZt/2JvBhGVEYgMct8G6hHamPTJz
	 FrE3ov+EmQg6dXqe+Zh7zbb7S8WNRqOPitWwiW0UMEK6NJVfO2Fg3fxFCBn6zk8h3XdMQ
	 V187fRit1joe2z97PnwC8Z++8oBT8sDO/MfgBl7vkYWskiXT8GsDeTpGBtr5G+kFf7zyK
	 BdB9t7WcQQiz5iDx+AOvlk0WSiDz2bn75kuYHf9Gj5xR3jrNlOjzBov7l9PEnElaYFXmQ
	 u/R0exklPoiHCq+UvycQt/iBCNyb0Z3mg9igY0uWdK+bwo821zIMg6FoFvd3FN5KFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932181;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=50uIV0TN6Hx5jXV6WuIpmSF8al0CxBXu4nY/kLDH79Q=;
	b=fUWybyB8FdiK766VsruHCgMa8zLHqZOojX0gcw+SndWMTh+HCJWVuW1U25tISfym+Csp
	 +/WyNBX1iFHeieA9gVoSK0FGciMniNp0YL6Ll3/T+4vpALFlhhh0rScQgPcAZmltCTnPe
	 qF8y5PiERR/k25pe/s/MAdF2Nb/Xom81NOQAUipiRbT+Sbcd4ynMlXyIwD2L4zpWj+LvL
	 aqlr8fujHzRUbFE2T53X+AJGRn/1tXIE7NrIsPfgPh49dhZz5HY544oGx4DDdxM/w0+pc
	 KagvjBx5WnseBzguMwwf9ds0Gp8kM9YwYNrWfPJINOCRpj0uAZoFbJCPeohbjeaw3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2B0606A333
	for <linux-sunxi@lists.linux.dev>; Tue, 22 Dec 2026 09:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfuZw-000000004zx-38Hz;
	Tue, 22 Dec 2026 09:36:15 +0000
Date: Tue, 22 Dec 2026 09:36:11 +0000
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
Subject: [PATCH v2 1/2] clk: sunxi-ng: h616: Fix the audio PLL sigma-delta
 rates
Message-ID: <bda63b6bf8e81f9f91c91fac57ee481f863a1ae6.1797902264.git.daniel@makrotopia.org>
References: <cover.1797902264.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1797902264.git.daniel@makrotopia.org>

The sigma-delta table of the H616 audio PLL holds the PLL_AUDIO(4X)
rates of 90.3168 and 98.304 MHz, which already include the M0 output
divider of 2, and ccu_nm divides the table rate by fixed_post_div once
more. The PLL and the 4x, 2x and 1x clocks derived from it are therefore
reported at half their real frequency: N = 40, P = 5, M0 = 2 and
pattern 0xc001eb85 (a fractional N of 40.96) give 24 MHz * 40.96 / 5 /
2 = 98.304 MHz for PLL_AUDIO(4X). Store the rates in front of the post
divider.

Fixes: d0c322b6e4bf ("clk: sunxi-ng: h616: Add sigma-delta modulation settings for audio PLL")
Cc: stable@vger.kernel.org
Cc: Ryan Walklin <ryan@testtoast.com>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Marcus Cooper <codekipper@gmail.com>
Cc: Philippe Simons <simons.philippe@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
The H616 codec was tuned on top of the halved rates: apply this
together with patch 2, which doubles the module clock it requests.

The real rates follow the PLL_AUDIO_CTRL formula of the H616 manual
(3.3.5.12) from the register contents (0xb9042701 with pattern
0xc001eb85 for the 48 kHz family, 0xb9021501 with 0xc001288d for 44.1
kHz). The same halving made sun4i-spdif play a 4 s file in 2.01 s
whenever the codec had moved the PLL to its sigma-delta setting first;
with the fix it played in real time when the PLL already ran in the
rate family of the stream. These S/PDIF runs predate commit
d0cd486a2b64 ("clk: sunxi-ng: h616: Let the S/PDIF clock set the audio
PLL rate") in linux-next and were not repeated on top of it.

v2:
- split; the codec change is now patch 2 (Jernej Skrabec)
---
 drivers/clk/sunxi-ng/ccu-sun50i-h616.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
index 8f53605eaafa6..f18a025d20275 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
@@ -223,8 +223,8 @@ static struct ccu_nkmp pll_de_clk = {
  * frequencies with less error.
  */
 static struct ccu_sdm_setting pll_audio_sdm_table[] = {
-	{ .rate = 90316800, .pattern = 0xc001288d, .m = 3, .n = 22 },
-	{ .rate = 98304000, .pattern = 0xc001eb85, .m = 5, .n = 40 },
+	{ .rate = 180633600, .pattern = 0xc001288d, .m = 3, .n = 22 },
+	{ .rate = 196608000, .pattern = 0xc001eb85, .m = 5, .n = 40 },
 };
 
 #define SUN50I_H616_PLL_AUDIO_REG	0x078
-- 
2.56.1
