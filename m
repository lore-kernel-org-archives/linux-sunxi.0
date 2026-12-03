Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294156;
	b=JPHC2/qGmcZi+Y2iQTcTFuE4YzQfnNfd3dzKrBxbAuo5fSsC9cWksy0KkkhcAmnvJn/0
	 g3QFRCLa9yh4TEkfwwY+APl3HfbjKv9lxDVgcfPjJ8iWSxUNbpo+fe2QEP6j4RNWaVslk
	 WRGbRYVfgp+GOYiH5wrasR1AaLq1MyYZsLsUVIsnnyiz5KPjO5X17tMq/sV0llyAq78PI
	 p83+LejMxO5MdImrHl1E53MXbJQGEVBGc2C6gd4qjCPL2HmNKWHMVhlSBPyRw4/CtzFR9
	 UjI86yuFwxeU3qXFHp3NCHTTUsjAf37jE6IwhVucr7XtBVtm4+r3NlBowTlbgyHhn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294156;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=73k39MBz5GdI2fpFdMXwEzWeUo8Dzr0pBSwQQ7hSHag=;
	b=2VsFFfXmFJnGGj+J4UNO/fV/tsfj/LRsIW1qIYBXgNlb0+WXrbn2vi5MUmCQ2sM0CrAu
	 CjvzPUYlpzXjprArWJSr3w1DuQIpELxZ2OAohGoaXnOY5DKztXdZd3a242dOXRdBde5MQ
	 C1lo+mh6bRpIm8x0TOACPHtD1ku6e5SfDIfjqL/scQPNPDUVWgYIIzSQ9agc1L4bdwq2h
	 o46baL1BXKPcktPyUkDFZtHTV9flB114k2Ms7oemTKwLwAh/F/6/sVHNPV/CVU/wkWDr6
	 n5d99q3aWCJHvPsrTxjr2lj0mJ15Nhvb1vYlk9YrCm+n/KDsDFT2dgZhR605bpPVvIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K+eS/LFD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F474606A322;
	Thu,  3 Dec 2026 10:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+eS/LFD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D0D1F000C1;
	Thu,  3 Dec 2026 10:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796294155;
	bh=73k39MBz5GdI2fpFdMXwEzWeUo8Dzr0pBSwQQ7hSHag=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=K+eS/LFDRNuKNqPhp4pX7EsED34gOlQtXTxbPVUrs2ECf4flY841LAc0GoEm529zG
	 XdyiL6DJohfoGsHZq8z+lgjRgTG7mQ28YWvSklLFfkra9/AjXXYTSkuXEqSUKaazQc
	 lJMsFMzbMUea0BIqjbqLW9FNCkARO4hvpVQbNTNjzfPhzkGOM/JQjjMJab+BYKerTz
	 De+z7SP5ZJ8d+j8Qq4JBl4x74VDCLv5NP6o9huiCZe0/kmAGaoIHAhcp1kzBJl+OOe
	 ugiw7XTjEYp1ouRJSVpRgimV1Z7w9OjTTxTauSCf22BoNf8Qrt7MSFDmCOfEkzW2k0
	 raCS5PV/PvtVg==
From: Chen-Yu Tsai <wens@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Ivan Pfarher <ipfarher@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261203-orangepi-zero-plus2-fixes-v2-0-286df6b782f4@gmail.com>
References: <20261203-orangepi-zero-plus2-fixes-v2-0-286df6b782f4@gmail.com>
Subject: Re: [PATCH v2 0/4] ARM: dts: allwinner: orangepi-zero-plus2: Fix
 Bluetooth and USB gadget
Message-Id: <179629415391.248055.3801816760177446069.b4-ty@kernel.org>
Date: Thu, 03 Dec 2026 18:35:53 +0800
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2

On Thu, 03 Dec 2026 10:04:14 +0100, Ivan Pfarher wrote:
> On the Orange Pi Zero Plus2, neither the Bluetooth part of the AP6212
> module nor the micro USB port in peripheral mode work with the current
> device trees. The board exists with an H3 and with an H5; it is the same
> board, only the SoC differs. The H5 fixes from v1 have been applied
> (bfa27cff7430, 4fb04f870eb6 in sunxi/dt-for-7.5). This series does the
> same for the H3 version, moves the common parts to a shared dtsi and
> then adds Bluetooth there:
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/4] ARM: dts: allwinner: orangepi-zero-plus2: Add LPO clock for AP6212
      https://git.kernel.org/sunxi/linux/c/2fcc8d41d283
[2/4] ARM: dts: allwinner: orangepi-zero-plus2: Fix USB peripheral mode
      https://git.kernel.org/sunxi/linux/c/3150e2466136
[3/4] ARM: dts: allwinner: orangepi-zero-plus2: Share common board parts
      https://git.kernel.org/sunxi/linux/c/51234c979d75
[4/4] ARM: dts: allwinner: orangepi-zero-plus2: Add AP6212 Bluetooth
      https://git.kernel.org/sunxi/linux/c/c5a0d9156d5d

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

