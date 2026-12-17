Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538375;
	b=r8URRITrTQWyBiF0pV2/jSDi1hnngdglHsVgRQ4vlWFt+RiDsBilQMCYjMdWlkQWyGJP
	 PG3Zyvphygv9k5CRKS3dyuEBov1HUJ+mKuiM41tH+wCET1wQjNYYIgfl7k6GFvQJRSopZ
	 0ZL5/sJt6XLiCYl1T0YT78SsVNouhvetfT8DTh1JLRW/xrV2nKuXXBBBekKDJgvQG5xk0
	 bMq5scED5049oYWsCS97M2qaxl8aESKJetH9vyCQWfbzN5293bbHztebj811xPZgXf1Zo
	 p/uWuPPdCLw9GLFba7U2u8jYMLJRW+XHZ6Qyc0Q5/I8Sw9waDBvXV0y1sra2rsNdTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
	b=ZJUwdzR09v6MLlGYz8a4FCl/WdZrjztPkql2XaEH2N/MhxO2S13vjd7nQBhBpQBMM+Uu
	 1Ey6QCk0KWR/o+JLXeHIt4zsSXfDKqbUtvVIaa9lqH7Au4JzFPJpkFUGce9dAcD4abgYd
	 cLf/v5ijiJ80LKZbHTJAoXScY8AnOf0ddI99+TMEHgPFEi0PPFaiiKaqA2uCb165OCrNY
	 pytHAA2PGZW/SEaIgWCTv9cCQOe1Uc89R4BX/ufqMSvMpoSRTEr9XGQ4UXn5Sm8Ih9ZBy
	 JIDEIBaOvVLvG76DRGz62Jav4Tf8/6dOCkbgsiwi1wTEtrysrAqFMLd2ZygNPflxeyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gfQU0KWl;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFEB606A6A9
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 20:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFEB606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gfQU0KWl
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so11364375e9.2
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 12:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538374; x=1798143174; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=gfQU0KWlVIhm/MmyO5ervo+Ta79OGwyixe2y5TgCCTH3UMIJFlvDYifxUZpAlHBNCR
         YvcTQkf0YKZuzVS4JoU/M2TeCRDUe9fdGm3dk9VKRtuywKv9qZRCAv9ZcJ7eFKKmAWxg
         JqAhUGx+8uzkIMJPbVajOujGig3xuE6RaDZH7BCj1XySVbUdt9tsmodrpeZgKcm9MfpE
         MpTpkKZQKeJBJ9FvO6SNQVtUzgNgHLCrCk2NPIsqscdv+UMPyz2B23GpSY9fmJXvSMwK
         wraqQee73iFRgrlx8YgP6dM5PjfvO24DAwv+PJTNlgTAa7t5bMTckEsCvmb0DAJPPJYe
         0B3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538374; x=1798143174;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nG1sV2pVjcRonW21Ti0UNWhwIVK2j7grwYzifTCsGsc=;
        b=daSFucFL9thFCB+k4fzllCb8Bb3PX5YRE/N8Gf22YDFCaDy4kL8MN0oNhGK4g8/mQw
         6wj5hfavjMlZR3Ny9tFSb+s95DIjjrnDrAFzAF6qCYF5qTLNsYet2dYpNw4hQQdPinwC
         NU0S9j7LcJHHuq5ByMpm+CCs+ZKyYHJAKcyVD8nR2QBsmg4rgt45bHZcKWnTOgMu/32p
         2fCFCAmxQHla8+PCQ5BFbVcFw9OBpLD5D4l5fa9kxoVD7wE4cLZnKitrhkU3EykZV9xj
         P1oKBt4Ce3KYbCyBEAooRxipCmpRxsLZ63UHbqG6/6fhudVtmvQ/1fMvJNIBo4SA6I+J
         V5NA==
X-Forwarded-Encrypted: i=1; AL+hErEHY4/8bIGyDizehqCTvch6E+Dk7HeRqqyF9NDWfndCpLnO8GH82SyIo9Y9fcXPwyEsjO00gO/ix9up5Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFgrRiVTPhadpVljJ4GS3KsmppqM5+E5vJcMlT/kHV4rye3D1rK
	SLfZdP8BfD2eBJ0PgVmOFbT6fPj31my4jK92lwRLklBFdV2EhMEZmNBIpS9tY2MD7nadXx2jhyS
	mzms9
X-Gm-Gg: AZFdTZeZxWkKRwip7yD7UDb/7CMSai0QezOT7TR/UQ+o9YOefhCndOW6pOUGmo8IkPj
	uqGuAdN3azBjd318y6eXZ4pEHP8oRDB6APd9WxuJ7GfBwz143KpNZ77rg6qaCoC9uWflteIz9+A
	nPyHg02eFr4rr1Evn3WHdHT0t2qYg/1ABJwm/amuu7fXxSLvAO4+1wSQuT0lxtXOly8mRSFAzyf
	OU6LJJMd/inbD7PwqW86EGEjdTl8ea8hg3Fc5gf6GvJqFosT2sW35BjesaIygNUZvmjoxgHflqy
	360E5hxSDDmDmxIR37XWEoHBPtZN/NkDuYMsTXk22MB3+Et+L6MY7cHXXoiN3HfI1aPXCiWVih/
	g+57drQArF2sARSvr9fJcNyPRgbWMIpM+WX681mSSXElku/GFI1wlUMxMzt2QCXqR+FP+LTcn9c
	uGPfU0Ri+Zlu1MEVpLKyEKoNrfTLHG+hnaxSfJtMdf1Zjjack14uMc+L2phJzxYOGVqiL6ZcU9O
	/8O4c1E0d/iEOpIDtZueqRkyzM4acS/LCrK0iS9hgqhnF4j2rU+0pX8ZHb4jvplB8IURf+vllDo
	2F4V1I+K+Sz2lU7eokMbtDrrtZFlJLc5XFjh5t/NX7pniUo3NN+B1VANACvS1zW8RxEPlA==
X-Received: by 2002:a05:600c:37c8:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bd9e0cee8dmr61810835e9.24.1797538373761;
        Thu, 17 Dec 2026 12:12:53 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm10575225e9.2.2026.12.17.12.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:52 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:44 +0100
Subject: [PATCH 3/3] arm64: dts: allwinner: cubie a7a: add SPI-NOR support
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
Message-Id: <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1040; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=NODlL5H3bBuwkwyBn7qDOE7U4irrVbIPdwgUFQCAt+E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTva3fl5ieegoLOkR+KH5O+edmdPncj3RjEs7LX1zT
 qDkZ8bWjlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEzE4hDDP8U3DPlagQX1x5sY
 Vt/wym2eNnEx944UplbHe1ev7D7zdSbD/8IQ5eW9M3fYLZVr+P6oX+aFgMBnD62qVE3leX9F6g9
 f5QUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

spi0 is wired to a nor flash on the PC pins.

Enable the bus and describe the flash.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
index d3f2709d6de2..4584146f313e 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
@@ -372,6 +372,21 @@ &rtc {
 	clock-names = "bus", "hosc", "ahb", "ext-osc32k";
 };
 
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pins>, <&spi0_cs0_pins>;
+	status = "okay";
+
+	flash@0 {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		spi-max-frequency = <40000000>;
+		vcc-supply = <&reg_cldo5>;
+	};
+};
+
 &uart0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart0_pb_pins>;

-- 
2.53.0

