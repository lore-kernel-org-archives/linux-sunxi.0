Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712363;
	b=ah7PZxLuRTwRADIV/ih4KrhBjEZS71/jB0wIyuVHsz/pTjiJmp6IwbjipkKDjw7vA/Uf
	 z1SkkKZ5IyvdO+n9Cr10/QpUbVx4ji4FBsaVdyPEbFzsHpWYkoMck93iJDrorPlpsPuil
	 3B2b8WyiUG08Vd8Df+CVwZ2pLwq0E7+K+hQis+wm+TrSno6asLLh06oAoQj0L1eV1Pjjb
	 lD4C8A65cyp/iMllI1VATVzCG+sebJOUG5dhb9hF8EJtTjaeFaoYj1jwPycyUERKj9/P6
	 iGeu/tCh9NPYJ6h5wEvYB+6LLGLwkHnYwORtJoyBeoXMj73vHjDZdUIenB4F0rvmKsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
	b=21tjaEVaaSAryCzHhPUBa1EgCAFB0+n+iMGTRIPbeFntuUtR6/4v5LHzYB7cmHZdru47
	 ctDBwQiB2IvZ1rRsgmvNiKo0kHvzZnFdmY/xg0X0yVm85KRegrwNLoHxrXj/8CVlyaAU0
	 PydW9XfPeQhSTj1ujYPI/KMrvID67bUgMNi0JliijDsJN12xfg8pENidheFkFTOwTuPka
	 fPKAKhGnym/a443z/HNedKduz4OujR2hFh0ZqgP4/WJjAxFsadnn1rOdH1f4Z7xrv3b4s
	 v05O4xYOCVrWLHxu1mR7nEdL3/vCzJSZZq0vVJenjRRcrvA+HNZu3zSTCEvQH4cNhig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfya5Osy;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98496606A684
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 20:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98496606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfya5Osy
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so26568185e9.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 12:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712362; x=1798317162; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=wfya5OsypXRPLuudBre2DhZstNkmXhxR8dzzY6bFWJoIUo9F7DHByRcUy/q6ecnZM3
         ++I2PKEi5yiu2v7dKvR3vJ59nR2GO1djeDNSzYy8nbFTw8trRZAOYSIinMqgd5rOVZQc
         ZmDklDro7XydlQoIWBeARnTtuckQPmmb3tfrNJ2ufTIpx/44rER7qn8aweOfb51DG6i2
         CBLIzu5Q0Ss7XS0Rb1hJEA6v0HCJvDCfFYIhEUioGwJP4IK+12mw9nNJx0F/hGHpYN4D
         9YChO4iJFzegItMmF6X97O00ATEeZ1WQQ/6/yyj25kvLK07BpYN9Xm0C46VKxctkRtnH
         MUQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712362; x=1798317162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPPtr/l1wlDkbKEXM6nS8CMSz7dIEDjli6FDfFzqG34=;
        b=EqttnAe1merEB7Y9n/MvxlL6BcVOjAcR9tas3mqwJ17WY5qP4cS/offntRI+xQxBxr
         hsFrhHNp0h4rNMcYeq7p6u8hDPjIYRAPUcQXyLYaAz1jHjCsZ5CjcM6iaQXhki/cDCEw
         TE6daenINn+lrbFiy/9iJKzJ4huFJWViuUX49i9HRxGCJSj/pWQkSNNNqzwP2ldrwbzW
         HV77OwBjkEX4vdzHjua4bMCJjkqTGvHkDq8+nebWI26pzSYFjFUkU867Wiv6wZItSWft
         12gfNqsvlpEMN6E+GTRxDPx22CENTLDCWFLEXtQGBunUagSnKdCOnOSR8FeKPMREKTnD
         3ufA==
X-Forwarded-Encrypted: i=1; AL+hErGUJE5gfJP/YxJxlFmZTm55xK4vV6xz0QWysoMu80WRv5Y+jelvCXNPyZT1JBw4KTQJ9EIlky/KBXIf6g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGB+rmCjG54/SG4d+LWWPnEWxbo+AaVCAUDnTWbIE/SDknxRi3V
	dtly+uyVnEKOx2C20rPrVeanoRJMzIQtr4i8PXB3EK9wghdyU5dkOMWq
X-Gm-Gg: AZFdTZd4UO5DHKvB0WqU4OUfny0st82CULaPUkdAibQaKlR4gWVLlmSsRbsVl/e8MXG
	q7HeZQ5z+fhIno0/tii1gquUnagOICMhDjTtW25gioTQ/wzIjUGEnd82EeG/IRO9VTpZ43yRevO
	gUbqhzof095lQS84UETfDg4qUKXAcK73KD6L0Od0dpWGp847QrdjM5TMTYof78XoOiMLA/OBWMu
	TpUqjGW8RSRVfGoiJ377UqYVA4Kbi7zTxL/EI/5EVJXujoT2jgaLmFtXDvQWIpGpQ2HfjKpauRA
	0xUN0hgUsBX+5lexD3APtfux7++X9zUXhfXvQjSomJ1ewb4k9EJNOGWzPTDg+2NL9d9xhPvrZl8
	PIRsZ4EYjzZo93foB1qBywadvOuue/OAqSSWIKeLJbPgyTcweW542xAWTTPFniITWkS4M5+pIwx
	bAgp5allK8rGa5RToRqxtbImhMgGCw04Le0iny7sJ0zs7P3+oxdl5siVWZhO0vNVxzBAcYs18XN
	7OvAyblsWz0l85f3ntuRVtPG4FcPCwD2sUW+7WXbWxhkDXDSqBpZ+SY3RPiuNP/0n/DdJbwZkl+
	vKzn1UncUcviWutn9yAAhG3CKA9mDx5LxV7Z9Ak9FPdRs54+57SrBQ2TFYTOeQplkkmyZd5DiZj
	0yxQSA9YCwCCCNMmesB6Fes4mlY8v8rTTa3/xCdzbEkV4og1X6TNCh/EXM2/69mLX
X-Received: by 2002:a05:600c:3f0d:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdb254e0c3mr42628115e9.13.1797712361985;
        Sat, 19 Dec 2026 12:32:41 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:40 -0800 (PST)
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
Subject: [PATCH 5/6] arm64: dts: allwinner: a133: helperboard: Enable audio
Date: Sat, 19 Dec 2026 21:32:08 +0100
Message-ID: <20261219203215.343285-6-alexander.sverdlin@gmail.com>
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

The core module supplies the codec AVCC from ALDO1 and CPVIN from ELDO1.

The carrier board has a headphone jack on HPOUTL/HPOUTR with the headset
microphone on MIC2 biased by HBIAS, an onboard microphone on MIC1 biased
by MBIAS, and an LPA4890 speaker amplifier driven by the line output.
The amplifier sums LINEOUTLP and LINEOUTLN at its inverting input, so
the line output must stay single-ended. Route both amplifier channels,
as unrouted pins would keep the amplifier enabled while idle.

In single-ended mode the line out volume and mute controls act on
LINEOUTLP only, while LINEOUTLN keeps carrying the unattenuated,
inverted signal. With both pins summed, the line out volume works
backwards, so the speaker volume has to be set with the DAC volume,
keeping the line output muted.

Give the sound card the board name. Jack detection through HP-DET is not
yet supported by the driver.

Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>
---
 .../sun50i-a133-helperboard-core.dtsi         |  5 +++
 .../dts/allwinner/sun50i-a133-helperboard.dts | 31 +++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
index 545972d2324a9..240a33775d331 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard-core.dtsi
@@ -19,6 +19,11 @@ aliases {
 	};
 };
 
+&codec {
+	avcc-supply = <&reg_aldo1>;
+	cpvin-supply = <&reg_eldo1>;
+};
+
 &cpu0 {
 	cpu-supply = <&reg_dcdc2>;
 };
diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
index 694c0cacf9064..d93dcb408f4ca 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a133-helperboard.dts
@@ -26,6 +26,13 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	speaker_amp: audio-amplifier {
+		compatible = "simple-audio-amplifier";
+		enable-gpios = <&pio 1 7 GPIO_ACTIVE_HIGH>;	/* PB7 */
+		VCC-supply = <&reg_vdd5v>;
+		sound-name-prefix = "Speaker Amp";
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -50,6 +57,10 @@ &ehci1 {
 	status = "okay";
 };
 
+&codec {
+	status = "okay";
+};
+
 &emac0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&rgmii0_pins>;
@@ -127,6 +138,26 @@ &rgmii0_pins {
 	drive-strength = <30>;
 };
 
+&sound {
+	simple-audio-card,name = "HelperBoard A133";
+	simple-audio-card,aux-devs = <&speaker_amp>;
+	simple-audio-card,widgets = "Headphone", "Headphone Jack",
+				    "Microphone", "Headset Microphone",
+				    "Microphone", "Internal Microphone",
+				    "Speaker", "Internal Speaker";
+	simple-audio-card,routing = "Headphone Jack", "HPOUTL",
+				    "Headphone Jack", "HPOUTR",
+				    "Speaker Amp INL", "LINEOUT",
+				    "Speaker Amp INR", "LINEOUT",
+				    "Internal Speaker", "Speaker Amp OUTL",
+				    "Internal Speaker", "Speaker Amp OUTR",
+				    "Internal Microphone", "MBIAS",
+				    "MIC1", "Internal Microphone",
+				    "Headset Microphone", "HBIAS",
+				    "MIC2", "Headset Microphone";
+	status = "okay";
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;
-- 
2.56.1

