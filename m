Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712356;
	b=k1i+3aGhg8r/z5mCis5shrl5UzCdd3JvB27r67IZ9+x6Rc0EUenkFVFUMSDp60TQZKk+
	 Ocp9YfOLiGZnJOhSIccxSdMnW0GUw8KIJoBdnwApGYyVYGa/UIbELUyXFZB7tX74K/LM8
	 TrTkxrR+rqv94ED58aqAqkYS363Q8vkLHLRjoBRDq2bhbN4BKJm2n7bhbRC/q08TSC+YO
	 HAIETKGpYBYE0oOJc4UPssv/t/18d0kI3L3tzgdx0eznjLziwksqxUT/vmmm/Ub8VtLRr
	 ihkluL1dnB+JtIvISaYPqkJg074GbC7L3oa0HJQ8AGzaL+3Bf3QvX7c1aD333xYYdsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
	b=rXSq/qfl+Zusx4+X2LTZ1uqct1wkKZxnTIE9eaoXTiIzmeqhTXwKye0OUVkAg/gOeF7z
	 FjnSZMrBXRsnbX0sIWvGkrXETHUXh7kFgh/3F6XLGpyutlZl6qjdl/Pf6N67ob8oXKkT6
	 /31JeYDW+ZYSDRhi1D4O1N0AhCdzENpvYmfHjPYOsItjWmxlU1HEFWwvSrihZbRw1DkBn
	 Zhl8/77iQ+3IlZEjRgUXZQg6mqxgzFacL/m3+oOZoX+O1afwCkfhUt6Acmtsns4AX1Tyr
	 NeO6M3S6xLydznMlgRqCyHBqOI1BUMm+5Pkahqb1QltVd0bgTG+0XGLfxis9MhWOeaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrOI9RAl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF538606A332
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF538606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XrOI9RAl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so30018695e9.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712353; x=1798317153; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=XrOI9RAl6vfV21NauvXJcrIViiPbtrxKho0MNYEQX746poDhBKma/CUY5wNht+nviA
         Ll3XFXwywRR2CEKYfXyDEelPqbWD8NfN8SZ5kNJf8XxrbE/95Ut2fmue4exEd/oGY7BM
         MWgBT2wa7fF03/JHWn1CnA1XGISbFDc4u9OVZ5lQHah6YgZ3Y2o1wzvNaAnaIBiooi4K
         6hChhnlH2xzjCTxbKbp7a76i+jnCz9YfYEc1pag9tUzyaDw100Rgb7S7L9dW2dUZunZI
         qkoMv7NilVLDFtA65WSRd0t2hBJf9JJqp3NATUQSFBvByF7SJ4FSAqDig0Txhke6ShZt
         Lzow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712353; x=1798317153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=Aig1p3sy76bHjoEz/+uQiZgPWBdXnpoGGEpWLfsi6An/LnnBR634g7R73SJo0uepGe
         eZYNqJm7mlK3Bb8kie0AO90hrB/Y3KSbqbcvTuZ6cHUiTT8Pms/pIvQge84BkSJAngWH
         aBSoIghcbWv8sMNPNYuqRDMC4FGAkSMyR8/gb5SweuzdyIjredvL5iAZUG9VNWBd7UBn
         6x/VloE82lPvLS76rNeWzm33Ijm3D3tb4zO63n6huvaVlrE1S52q36fCEizh8WIzTVaV
         McRd9VP1gPliogJ1Y1faP7VibfXwx0zxkmaPa1+nx0iD+fTEbw812SRGBazjaj2wSRJY
         DPqg==
X-Forwarded-Encrypted: i=1; AL+hErEpcPLVTEg2OJ6nqeDSlfrCL7YMm92u6d3YUSVBqlNbTUE4ERTZiOXa3C/xDJOVPVQI1DuDoxZ5BA/Zww==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkQAEV43vuiReF7wHLjQBkdeLN+4vtvk9Tbc05XdvjEhwQB97S
	LjpCYzk5RZgcKU6rJmqtxBWmAOekl11eLiR9Smdn9/GFp/EJF6idXCAy
X-Gm-Gg: AZFdTZcFCdBOUgit9jDW6EnCe4sxpt2d1gibbJ648zAGqzPzDU8rgH84nFG6Q9vV/0K
	lzO/3WUih/afFk0MdE95XmFiz03/O0tEjy+cHmZneIn9aXmimx7/2ZpmN+hod9TFo3qrnTpStrl
	nF/BfFuDk0kK+CM1i2nleZx07rozv0FjtL7QwvPWA/76D36hGmKP/1pSj2Q3/8kAjQLzp4z81Ad
	H4NPjaB/gc2RCwnC2w8EYx/uSND8DQQaQ4jM36qSTmGhagdFNNvJ0HWmofIb0bl4hJkV2lRGKie
	krD6bSiJYL44u5YoDraQ03fiWZryqp+te8CtH+O6gxzZ28sWyOwILf6jzUfNCSmaUNg7Yop1JVr
	0fDNwPea2wejAjH6R5TyvTC01jsqdzfx5oUNLT9N/RAUBc7PCcuVg9wO6C3DzyKOtTELeuDsxcV
	0XHveoFw7Ma0bs0BzliXH+s62hxzryFADEtC32Aw0YTaogehivwqWhAX/mG+TFUxxY9OXcr/LN5
	HRsX+YjB0+zov2m1IonrpEbGX5wAMANGOg6C9K/lFLSR/5+792YNNWtfXQCpmTrt7ugqMKUZXl6
	LGXE0ZPksA9bygPgdNi87cMvh2JG++QySFErM6dALIBa0quRDuMnBDUlF/EcWcWxJPxD4NCIt3P
	r46e0yxgU6+zf4Iym0CnlP7Rfo/0j+3LRBU8ZpgPHfro=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr46497355e9.22.1797712353074;
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:32 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Subject: [PATCH 0/6] Add Allwinner A100/A133 audio codec support
Date: Sat, 19 Dec 2026 21:32:03 +0100
Message-ID: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds support for the audio codec embedded in the Allwinner A100
and A133 SoCs and enables it on the Baijie HelperBoard A133.

The codec contains its own playback and capture FIFOs, so the driver
registers a single component with two DAIs, the FIFO interface and the
analog codec, which a simple-audio-card links together. It supports
playback at 8 kHz to 192 kHz and capture at 8 kHz to 48 kHz, the headphone
output, the line output, both microphone inputs, runtime PM and the DAC/ADC
high-pass filters. Jack detection and the DRC block are not supported yet.

The line output can be wired single-ended or as a differential pair. In
single-ended mode the line out volume and mute controls only act on
LINEOUTLP, while LINEOUTLN keeps carrying the unattenuated, inverted
signal, which matters for boards using both pins. The HelperBoard A133 sums
both pins at its speaker amplifier input, so its speaker volume has to be
set with the DAC volume.

Patches 1 and 3 are for the ASoC tree. Patch 2 is for the sunxi clk tree
and is independent of the other patches. Patches 4-6 are for the sunxi tree
and depend on the binding in patch 1.

Tested on the Baijie HelperBoard A133: playback through the headphones and
the speaker, and capture from both onboard and headset microphones.

Alexander Sverdlin (6):
  ASoC: dt-bindings: Add Allwinner A100 audio codec
  clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
  ASoC: sunxi: Add Allwinner A100 audio codec driver
  arm64: dts: allwinner: a100: Add audio codec node
  arm64: dts: allwinner: a133: helperboard: Enable audio
  arm64: defconfig: Enable Allwinner A100 audio codec as module

 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 +++
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi |  29 +
 .../sun50i-a133-helperboard-core.dtsi         |   5 +
 .../dts/allwinner/sun50i-a133-helperboard.dts |  31 +
 arch/arm64/configs/defconfig                  |   1 +
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c        |   4 +-
 sound/soc/sunxi/Kconfig                       |  12 +
 sound/soc/sunxi/Makefile                      |   1 +
 sound/soc/sunxi/sun50i-a100-codec.c           | 816 ++++++++++++++++++
 9 files changed, 1022 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
 create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c


base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
-- 
2.56.1

