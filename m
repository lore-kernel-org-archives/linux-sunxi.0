Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265968;
	b=ln6cBvUykMcw94mwD0rYuP2RPDxSCl3/hmC0REFWf8C5JBCCkaokzTG0LUsD8Kg0F8dV
	 bU6ZniDmK1KtVYL6cpENFfCmzUhs9i+3uuqdaWl2+dPoCP3CIKjupJSHFkEoSTfV1rV4z
	 sNH3x7LqR5mvRuixzubvZ64FeMtSNDEdwTZKWsUAdvOwP1Lio7DBKnX8qtvqOu6fTDG2U
	 lQZrVb2gJm3ERlJXPQfKqP8lMFW3LJPRoVURoa61N/MTAztEY0HxBuu3rOcsMd6OJIsHW
	 uKdZjXc/kg18vDjCifQbR3RGByatgK/jmU3qmcQPo/VSaW7DO6oUBh5CPlYwnl/H9mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
	b=OV+DRe08Ix9mIK/2Lp5t0dXfAvf+9GNELvkHbbJCjimMn7qTbbSF+ag92XZm/l+jpDoT
	 dN1WVllSu+wfyOvBMp2xUWbWVR2C1GF8rWQDWOzy0He8uRo3qQYdhKzIak92P/UJ5Nbj7
	 bKJ8pRMLTVpaTRTMA3fwa3j3hXHCDVfJSDkSsnAJ+uU5xDYl+MqzRLfSZLUSvnGJX7CRH
	 T+d+ux9u8dmt0nnJRTRNCzzD72j3XqeopYEj6cYjz2Lkc8ELZJGjbQ8jFO4SYGl6owaMb
	 SjQsPmCEM4nUKGVEIZMaJv13eUGDknOtCiCmvW7RCce4gbfZLARb/gNwGtsDZ4VGq0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFlzOQR6;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD05C606A682
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 02:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD05C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFlzOQR6
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so1813183eec.1
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 18:46:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796265967; x=1796870767; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=hFlzOQR6USwa4qtAUI2o7mH3KqQ5T5i1wVj+T2fDLCPGr6e0qge8VeDsaDai6AjpBU
         lrN/Jx5Gaz64B1vrWJWZ/57tWtnFmrHjVL669P/JMtjn7EbTWMZYFeq3hH8frUlAZcjQ
         Au874DWOKikBNFmZyJF7aaDw4ttdvj5mPPxzA3S/dQY/2G3RLNt+gQbk9w41En2P8EnY
         T1FYn+Q44m75FckkBO+Ow48xiJh+3brtM4tKqiVud4GZ9v8Kdplk+XJLqfIDmga3fPte
         SHJjBUziJOR/LMapqtx+wEvNkUrIW49rq3rJQbQWUv4fO3h5FXRxcEKb81yeNQn3pMik
         7nWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265967; x=1796870767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sO6DCMOkusA1T3Yq3QVmdgLV/W8NitYyGUFvjc5Yh1E=;
        b=I+EdRwdlXPXgnikxR6ME9MMCM6V4uVS9e/ugzfCbn901AIZViZrytkOV9wbSVIy7As
         Zddnub1Fd4Xh4LYZEELXXtYmG9BXz2Y6jwd561/Z1SU+noWxH0MJIEZVRtzjBgXR/YDr
         1m0lVZ+jdxvtVB5ra8fL7Oc47OMSDs12CRLYAEUtLJ5+Yz1dwtTfHShfueOCpTow7QDu
         AQtKtp8KMYcLAho/wC9HNu9tSzuK5AhEwOWO5LV5YAaJFfrwrw6yHxNB+cPTmLSDH3cp
         oW7yxP6vNFX6+ZJmix1Ut+NE64jkeH/dt+6N8Qg3Dg8gAlPqM3yLD/o/p0scdRDL+u8j
         fxqg==
X-Forwarded-Encrypted: i=1; AL+hErFMGHdQiPaXvP16c5RkvxlIbOop7pwkPKlJcEldrNEIpB1yTo0rMzZy9Y4vITuhNHAk+8j8v8u9bYhvOQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/rO1TIEasHSjRmmIz74lE7BjrMpjNWh6KywdvnEBocIEDxmD8a
	dEpdy87ckbzlmtpdHosk0Bmkd+kSRhwh9/3Aj4TGGnHwf+OfoCgvQEZa
X-Gm-Gg: AZFdTZeKnn95zQDbRV5N0a6oeh7o1pKORyuSTicDsqBMmEHtQ15XtHmGGacxad1UHwv
	637cMXHzhNXcHqp5Duyg86o6Th6OCAZ5T61DvxTOgJXXR0jhnZJhx82losMMtbU29VDrVwekcs+
	n3gXCxW4hWdCC1sYS0JgAMU8mdExmvoBB8H+qjWErzeOUcrYsUQcrDPTFQjO9u9fiizKJ3gsPlZ
	sYZx8qc+HCfmnFSDpZowxBxSkVLepVBzx72wfsBbU+XcyNyBZNzL96AKnhS2+LU9YxP716EFOvc
	2KzQ9nv2tLPXCnJdOtuUkJ3w/QFu3MjxuPNBnHhGOKzIVnoQTIhYP6+BemC6rIOT7oPiBvXZUG+
	FB/P97bt5tI7nbBlMjoD+vJcW02Rckp3fxrQjsFVe5Va/7R7kLNdnF52gNI6WxRuGl7bNnDp1gk
	9niUy6pVnH1kGsUo9GGdl80qdJoPieFiMYlKiTJS2i+3R31uua0sfFdSFbDJggNGXqgenrB1Z2R
	EyFVTQApz/MDw26pQrEM6l93AbE0VJ4Q/Rd6raHMr9CFqtXTizosoKVrzBWPbwC8/fQsJIy9nj4
	h9SsdaEm5Iiw3/OFN5umPXlwvSgrKOw4Ky1YmNrJD82B9pDUbBWZADI=
X-Received: by 2002:a05:7301:4209:b0:369:fc93:eda5 with SMTP id 5a478bee46e88-3857054b988mr44986170eec.39.1796265966831;
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm110161104eec.29.2026.12.02.18.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:46:06 -0800 (PST)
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
Subject: [PATCH v4 3/3] arm64: dts: allwinner: a523: drop the PA GPIO interrupt
Date: Thu,  3 Dec 2026 02:43:37 +0000
Message-ID: <20261203024338.13729-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-1-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com>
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
2.52.1

