Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380159;
	b=muCw4jUdpXAfK0knc2/BiCE1Pl3L7ta1gi5W0AmsG9G52WQStcyI8lKfEkNJMVHR5PKm
	 4nb5FH/lvuenk/oU55xIGheX3FPc4joMtF30uMhdR+qxcaBQSgpXuuvHcg2WekzDXOEwL
	 uJpseD/GNqpFiOfmm5QFVpnCkjitwoXr+HTNPabBG5wDJWTdq969NzHENtPP0SA6k+7GP
	 SzK3OjPfmS7B0HqQDHQpw5nxtPgtHFH9V1hcC+XAlui+qoSGSJ72SMk/Lf8YaF4YDxp6o
	 OIJYRKlSQZr7/hSJzs98YblzxpDg/ujE/cLcs6gE4bjXJsXnVaj6O88tZvDY6nFQzEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=T6EaAxyAhe3Qr0//x1k1FTwSxzcicufhW4OxyMcQIgJ/blEpluoh6h+jlMLOf08VH5jG
	 NQcF0M6tfVXmFjKpd/q502iavu7jY++LzhQvVb12D5vXfLDHZG04mAJVo4FWLQ+3WANpt
	 A0ThM0Mq9Q+6TT31cuUNWrrsOVXa6zQpkpag3Ze2N0SfBcacmF+zPwEs9mIsf9ccTlGSA
	 afzH8MyHtN0259dwepzCNSySR6MJFoIBOhqmcRqoY/RPKJqMICHOPry5XzyHUri0vz7BA
	 BY4iKsjjiuC3/AOnRmZF4Jtj0WZLoNXF83KFEketQ5NA7KROlRN6O65DZ69S5Yi6QkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPO2FJn1;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC7A60A2623
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC7A60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tPO2FJn1
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7190d9bdb2cso456337eaf.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380158; x=1796984958; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=tPO2FJn1/n5q0J7UoO5siGgjcrBIOpEQNaJcNf/s6NhuMTfoIp3vphfQ57A+dydEZy
         OajvQ01fDelhk950rLz7T4kSNRVTuWJZtqVY+L4tLFHUdyCRZiz8OpNl0uBAtVEr6HuX
         HDeOmD0MaVJSRwfppafXtY/jhdO2/C5XZ1EeCX+Oe+OsJy3QgDuilC5RZCeyxUoW+UoB
         z6TEHlKukhNdXdTZWpQSZr2+WNJ2MM1BXA5ifV+Dj9GL0Evi6sg7UUG+qoDs/8DATeLx
         gScB9l8xNSp2DGvyiAEPMI97Fja4DAt/QAmDV7PKS7qrAZABF+iie18oYhXpW7JTc9/8
         yjVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380158; x=1796984958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=zawfmxm0ZFNC/CfftE4UzSLKq93xGhtWTlys7v+dm2Hnhy/16Hd5M2jF5ESQwTAC5d
         qXXLaoXOIramAdotNBn8BMX8sL7VuQfZ5l3et+G1iajWM9ni5XuNVDR8hRL7KuufORUd
         IfffOiSgz2LmNf46uIVe8s+jX/xI/OBklqJEt4AboTkrII4DQSRTxqcM6ndARosuUCWc
         iMjMLVEpZLuOO2xBKa1ZpSet5nqNk+ocdekNTJFzvItaUV0h3H2I8ZTyX9UgOXJkO+Gi
         zd3+TMVRqU/9KdaiE/FA71Rf2+GWhNzYlmb8vrYJVrjTS35WMrQf3YL/oh0vAQ9MsMU9
         X3/g==
X-Forwarded-Encrypted: i=1; AL+hErGhJQ5TbbVZwzY4t7lJUeWhary35Vy4uW2iQm27BxfNN1U1j31ohtx1yxrNEfxUrGqfQHv9n9fbPx9qTQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/znrPviwJktmSrK8NZcWZJfOwseEvbiO5aiykR5NXF0PneM/dZ
	sQqufpXyLzXsk4sfX6HA9+QPF4+nVh9KkvDe5+Aett6sDMRvkHpFqu0P
X-Gm-Gg: AZFdTZeDsoBDQo+srqiCx/QG9/1zY9RVqcoksb6ZfMZult9Nhwhzz8ivcrdr8f5x1V6
	w7tzNHHpfT/dGgAP0V7BDWE5/bv3WBI2MBODUXau6ohct2hdUtX0l+0Yfk1PC+zSWHqVZl53f60
	N8jR3cGLvVfuK04naektD/u9rdIezI0Sz6B0h8DJUiV1xrcw0rBcLYHY93+ivCPH9Fr6QRHOMkv
	Z7wZAdbk85sVjYBFTHrh8EEs5leUDjCBlKwOaKyOfFRSMu8X0X08iTMF59wS5x5T5gp7cLOdpQG
	DStbaXMHt4IwzA+k0SMEsXdIGlLWNi1GeO/u1UT2/drwAJdOTFOb6j72lUaUkqhpB8w75RZFPEy
	nHLz3CGbG7TUHDczQHtLPMfZb/zBbUXaS4KPsCJBny6Rr79jwwFD4w0hNUzKvm35grNpQyvs61b
	a8Fnfi/geJ2KrHhUFkKzf/cDOj6ifaqrKm0OLf08VuUKvMtCUMuXhTenWpUK6Nmbnw1wiWWNkeH
	XyB6+2UP/BH9rVdoSBv4hK6vMPtg4+NSe+Kfi0r+h9jMimXj6GPUeKXsPQ6rqQHpHZOJoB0uHmh
	czVSuTUWY2I8bLP/QE/Zkn4Ai+lneFDLhUmqrck5pT/nQn+hz5Ks7pcGJGCJdhsdw4HuRg5Z853
	3VgWBKBCAUAq4/gFcqDQ5mokpAbmZr2cctqLqKcznejMKTGBxttJTG8vn1jepYP92jVE3a+ybZD
	4ideSEyw8kNofGScyAwqcFOj7tf7oLIuDLH+j1a04bbzUV/OLyCY5R1w==
X-Received: by 2002:a05:6820:418d:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71bf22d7e3cmr876868eaf.86.1796380158581;
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:54 -0700
Subject: [PATCH v10 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-9-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

