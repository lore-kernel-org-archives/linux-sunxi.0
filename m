Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712362;
	b=UeqDgUScNG9vmXm7jXpDOryvZVZUTWKyMFkCVdVl90S7+Sj9sWEsXURwpv95fOgQaE9v
	 x7O+ZqPIi6zwm+Gqp8q5Utw2jPGrrstDEycWYrnd0w+Wp8nkS7nxsa9NyChF0ft/OnQXo
	 O7fb7C5HnyjqkK8RXeUyVxngOr370dRK/fo34iPjbliyurFsf2Xw2F4HFmF4LZ02rSVae
	 evMhO/6gzNGCtK7W/SXZg8xTykrhcNvdXMmfKhHWaZNbEYO3NmEiZbpxzC4DaCTT/H+sX
	 B9QlPbwaUkTHWn061LjsyBdMzYyCIvvpfzzpJE1l8CNz1WYBR79fA3igbbODOsWdwog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
	b=IpL+Ar5Nngfg+pNQr2IrMbSPDzp0RLui8Rtlsda4fK1AIK+SXJnlMc9sSeTtx3dOxrXX
	 w5qc5S2Wn+sdAd0Wicp7jeX2J0ZqdrO6KypIVSOPfwKYec48ZEDJ+9OcYvv2CczEL5OqW
	 5wWg6tmODwtFuYAYHAS7PhnPyE7gh0Ig0zf1Fyvrjz9c/9oUGoNNX21mzzjhv1l1ZFpHJ
	 wI32Z3ZYBgbvqAJO/uMng6/NrcV4reBE5KRY89aW6xjmn8eBuJ+qHfJjr8cWvzUa93edZ
	 6IbdLfCZUPVADiDeiwxEl8ApbnaKtU/F+2v3GATHR3VZrUmfjFtEAe7QqtuQ5Gg82MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfS8tNsa;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F3E606A683
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F3E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gfS8tNsa
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so26102835e9.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712360; x=1798317160; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=gfS8tNsaR+GmIr9h641LxdodlMe6ZtT6irUvrKfRMD4OW7jLEDkoPMgceIieQWqzsu
         nVkHx1kVgAV583zKISbYsEmRC9rM0TFBq9VcfstTuZzWEkLaRUG/NLbvFUf2LKoj2mV4
         1C44p/zCwWI06G7O7Ej56UcH7lg7whSZhnDEvGB3j9Ay8zcRhigN5L3EUAFYKJWxI3D2
         PNj/5TXvQlTuAPg7RRoT4pYm3zMG5Y1AOcJNBZmVPDtErk0ST3ucRd0h/XIJBhyK89Cj
         aM869Ujzf9R/HH85USaCDS8uDpXV47fZWS9Dh3iZH8vijGFC0KpGXtSWJVZOFfVieu8g
         kYtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712360; x=1798317160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzcXNmr4MuoaunYiMev2hmapyuRlZj8Hf/psrqZyoqE=;
        b=G8UZKFO0DaBaylzAGPoZuIsYdlYNKAECJUNjr3vl/jKpT0fsCRW/RQt4R9YXunrlUd
         MqFK15Uu9mKoEvkB1nbmpALeuNzUYILJ1nPtUTwHTzIk8pR9pBombc7UppfoEuOA3M/W
         3+SbRIbtS8iFQboYpep24YN/LIT+S8Fvjv71Rk53txa5d2hEB+kVte0OMNLw96JV5VUw
         zh623GIjYFhilV2WZBsjYCm87/M2qLgKKLEbGTYESwG7dr3Qg8gXcz1FQXcUVjC5mA7T
         4lziAUXxq4+I1bXqgj0EkK4zoe2pscbKsh+Bn83DI09wIjgWMFs+ZRSpkdo/JpTbydLF
         Qu1w==
X-Forwarded-Encrypted: i=1; AL+hErEsCIbx3Kv6QUDNBfUGIeEScFoluN8xv9N/9uYP68SrDeqxlwtx1lW1mH5zq6FjQ+tpA/s81eCmedoFAQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGsR/eQLRDrdGDsikY1p7P7p0P4Yo1t8Lvn33ecd1iS/bvfJ3m
	4/koGch4aBqpNc77YUxvABQqRxHZsaENL5XBp4atBAfdKGtiQN82Pnt4
X-Gm-Gg: AZFdTZfkw4vnynLu0Yk7PJYqJP+9CSzpsLJ+Q0vnm5lSmEMLoT3q0PksmQ/iakN+iUv
	XaNYyGQiMEhLTpVMddkewYfi+m5NnwD7g1ydzR/5ijGYIwsd3Wa5zE7ONFT43yS1XqgPMd2Wzgy
	4SVG2WhL9T39dRbCzxgLdFNPo0YygOhqJN8/wSfm1eDNpYmCxBvj3xbMloo61iRNcoIddfpTkjw
	5gRkXm98edgcTs/pYqc1VNgcsI1Yl31mHM5AI0/C5gDhqEMKsNFfjHHyVHlntNohZYujd2SiwQl
	E+LCLe+nag1/nD6YUMa4WhtS+r8A1cgf+cXNDdBk0RMYa1Q0jIX4SNM/r7f5+ocse4g1f/nLDxS
	7u+APYYwoMdzCYK22GoIbM0+JkiH2341PJamzXV1uej+icpffFpymF+NdP9tvVOg7rkO9XeLytU
	EbS3k/Iq2kKcMi2OypmRU/RMOtmBITN4aSWLsfbtK/5EyflYyHnAA/qO9UFPjYI6uRlrDg9iqqO
	GsDMFc09M11Tjkg7yCWCFyhxatX74Pou0yCWQ6vpWpWynli4EwUcNVvioqb+Aea7YFQY+an209K
	UnBTGsNroMj7IzaxIRpm09e/x1nrCxNwZV0as4Mnh9SeLgR/o0/vC0u/IqVoXOPA/Jl0k3Q5rwi
	5JEmPaAxAJaixfxe23f/xBZhOqKbMU+sqHHnh4AZkBR8=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdb2552adamr45652055e9.13.1797712360255;
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:38 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] arm64: dts: allwinner: a100: Add audio codec node
Date: Sat, 19 Dec 2026 21:32:07 +0100
Message-ID: <20261219203215.343285-5-alexander.sverdlin@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
References: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

Add the audio codec node and a disabled simple-audio-card linking the
codec's FIFO DAI to its analog DAI.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
index ba6020989ce97..6e62f2e8981cf 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a100.dtsi
@@ -65,6 +65,20 @@ psci {
 		method = "smc";
 	};
 
+	sound: sound {
+		compatible = "simple-audio-card";
+		simple-audio-card,name = "sun50i-a100-audio";
+		status = "disabled";
+
+		simple-audio-card,cpu {
+			sound-dai = <&codec 0>;
+		};
+
+		simple-audio-card,codec {
+			sound-dai = <&codec 1>;
+		};
+	};
+
 	dcxo24M: dcxo24M-clk {
 		compatible = "fixed-clock";
 		clock-frequency = <24000000>;
@@ -476,6 +490,21 @@ lradc: lradc@5070800 {
 			status = "disabled";
 		};
 
+		codec: codec@5096000 {
+			compatible = "allwinner,sun50i-a100-codec";
+			reg = <0x05096000 0x330>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&ccu CLK_BUS_AUDIO_CODEC>,
+				 <&ccu CLK_AUDIO_DAC>,
+				 <&ccu CLK_AUDIO_ADC>;
+			clock-names = "bus", "dac", "adc";
+			resets = <&ccu RST_BUS_AUDIO_CODEC>;
+			dmas = <&dma 7>, <&dma 7>;
+			dma-names = "rx", "tx";
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
 		usb_otg: usb@5100000 {
 			compatible = "allwinner,sun50i-a100-musb",
 				     "allwinner,sun8i-a33-musb";
-- 
2.56.1

