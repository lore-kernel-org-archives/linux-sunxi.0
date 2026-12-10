Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916597;
	b=CjgY4uTNKwH8LyPmEIMF0uLWWGlE9JklpSmcPdqp7fpBnPI0+zF5KxyRsGbQx7X8TOiT
	 /uOVuM3TP14S3JVPrVtSzZU/d/A7evevOxdMT3ollaWtcpPBboURFDsHim0MF9AFC7pzY
	 KOdiPk8fOn3DDoCbUiA1oFkOvAKEypLZ2EEx94V4JkjO+4u7IYd2hQzFyRoNmZ8OhaU4q
	 JCMdW1nmKU6fvnDp89mXowens/msQjn/83kQdilW5Y8/Bc0N4RG8arZ8k/6fROMBo7gPj
	 cNFsC/fR+Gh55Cr6R0nWxq/l8KZTWA3U3bdf2qMY6a5ObPMaUisGSHFKhOJUrjei6RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
	b=k8+tXR0RVbs9edCQ5ZuwOePcdQHlZldoZTTiVzFxMpoXtHJBHCJnbAL9JcLS9spMYW1L
	 d6dc+jnX02Hk3loA7O/wHdoOz+82qgoorT6e57GVijryveEkZjzHqEenWyvX/2AMwxNFr
	 8DFR540yPdVhLbpsZGsIZ9802ZqDjGSnvsEsDtH9So6+6dap/q90yd8r+bTgIrQMTNB4U
	 6Qx6g6eVMqLHUKZFuk5jE4amR94omyMpi6ldD7aZHHyrCmDKE8AZ5kxu/dJJ9GY0gOzIA
	 S9FfvttVd/kqNRLj3oH19JJ0j86AaOBaBnCgOD7Yr6EdQBPUtv/Uw4JhW6VKfvdT7QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="phdwp2/c";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADB9606A327
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 15:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADB9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phdwp2/c
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so17861935e9.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 07:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916595; x=1797521395; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=phdwp2/cKNXQ/TY4Zyemk7ZGosyXX4Pap3+jwZHlzsjRFiyzMDtFPpDQByF3gdlsWM
         yo1n0hfTmZjYL3hzEOMmxykRSEx72mPxWTfRvSrDllkwCuLKfi7hsfbCjhWkBXYoQbYK
         4DN9zrdUrge23cEdBlujQVx1bMSlZ4veaCuqaHG7WLvEHdp2vC/Ss3GQiUH1nfLT6eam
         hZ67BYoEIdWlXcg25CVF9a33OrUSwRKJMpkBMTHh+nheHYl+PdKd6/qInXXthlq7hPKx
         WlqpGmKhad4aqKdIuStJ9NlH+mIe/mg9EhqZh6igLp+SpssVKKKwmJV9be/KuCyLSrKJ
         xBzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916595; x=1797521395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3RH2Dl7djaxYT1LxLXrHfbCiMctAOFemhy7XXd4/CA=;
        b=XE8ARBixtXmH6CfRiTe0I52ZHWrLn6qkkVExmn5QnhbzVTnTrnLzyYvUJOQlY5Iob3
         26dnoHEDNw+mnTxBnkgFHvVBgxHzxVqOqpJW4SD47nhlANvIWe6JOSTtgib9pHIMEv+w
         ohEAZw+IgnkSqkONRtUuIswCiNhm7UEqej+9kOJccjQeCYaVvu0EKj47MjzcAurSrWMU
         0D8eVBvGHrrzcF5y111JCLSg4mf2gY6RzIizsf8oDDrL7F+jD9SGCrqEa3D9EhGpkrlU
         q4/A2rXOklRZMFcAiFqmFethQgywGHhWQWEdpuKL4a/99TwqbpimDPy9LsQ33d6AlNCG
         xZGA==
X-Forwarded-Encrypted: i=1; AL+hErFwXNNG7YHY4S4IV0nIYPaecVJvWRs/xQ0IUS78Ox0XiX9IFPbfVmob0Yh9cQP2Cp9wQJAFhrJFHgRK/g==@lists.linux.dev
X-Gm-Message-State: APuU4Z87tdkPXBkcwH4wBpCKxgyKjqkYUevyoYgoUDY2+o9pmYrnPhDt
	ddcoiopJMmO9mqwFXS0TLPAtDI75hTxSh90lwXE0vR0QOpOA/8bRGO5S
X-Gm-Gg: AZFdTZedLDofbtUFYRo63dFQTWX1ANA2PrI8pG35muTvDeQBvvuu5k8PeCOvoH+XMwH
	hcwtuOWn8KdFSq2AhIRTPSOeKONRC5IAJzdzUU87ZOc2X1pE/UQnNeoK2GyrfEFVBvM7ub/tJpU
	u8s2jYv0/rGtcoqqOGhSn6vWLVNJWNAS8fMLjlViWvMsbjBk6oase4tN+fEBJg8mNN6UY7VAdTa
	UZsmsek5zzXqjqxACVzH6bMejUpxxojfCVslSZhmDO19L5AvY+b3a8klfYSZ/Q0TFRcqakDtRDM
	plLpfcmqqJR1Cd/H6OwbDIXU3tomaFtW0DS1TR0o/qAxSxmLnaRTcPwZdlYNcN+xoGIy82nuTmh
	F/QXye2VveR3NL+sQcxpD8vwI8nKwmujRHZ5Guc8k/J+WwDrquqTx6/dyjzfs6ijHHR1bppqIJ0
	4d/7GJynV5xNkqCLKOxaAS6vNWnH7QtLNG4UDvT0DKlDnfDl0nuSc6a6HkVSYSjPIkVu9K8LgUH
	lQIPG5OFV/Z9QND+JY8G2K5PypzI2R5G/NZG29EaIvbidJH0T2oNL9aFegJULC+ndTQf+W3AZMG
	eln4hqsywUdFH++/xWZyHnm+5SzGGd1NoTeokEKHDAvgF4l2TXFP1A==
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr120446075e9.26.1796916594904;
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm53997405e9.3.2026.12.10.07.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:54 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH v5 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu, 10 Dec 2026 15:29:26 +0000
Message-ID: <20261210152926.355111-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210152926.355111-1-pmazzini@gmail.com>
References: <20261210152926.355111-1-pmazzini@gmail.com>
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

The binding now lists one interrupt per implemented IRQ bank, and the
A523 has no PA IRQ bank. Drop its interrupt.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interrupt")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
-- 
2.53.1

