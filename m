Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496830;
	b=rvstMSlVt4N7m7MT7za37ZEwH3oGjxVzr/jZXkAl7uLxN3tAls3nYdhPxA4terus7ZWH
	 BODpbpIICPEJYs+uG+XUCNM8QghLBZel38xdy36Z9UoGwZbDaDMmlwjDlAi2/0lw1BmXr
	 xiai7FqEcnyQrB+bmelo/FCruqYGQad8bQU+SJT6URvzmmrH+Lu8DlnkCMRsIFkhItTxL
	 F62flq11uAG/TWM6YIRyFYs6qJOn8VFXO6m8zV3juS2NnAjgKp6lKr2qyst7VUcadROaS
	 s7mYKizSi5hrFcAgIUP6YIMycM9wMfXXHWRNMcngzMCVep2pF81jw2iIv6SGAYl42qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
	b=3T2HxG44sO/dOOP0ATwX11jsPY9ZoPGj9/CTCRifSKISl/gRMPFo/PradAZ7k/lRzyH0
	 7GodoOzXVCAM2XZx04ca+9MzdWfDFwTPzGdp2PM9R5c9ApIFPGz9NL58mGgxsWeTmYVMJ
	 9UyU9H69KsLwBCw9caRtyYuJaN4DiTgd07ejECwHfirmBjFH7OMcLRfyt04Dx5RHN5Jd0
	 jbidEd2eFTkwhTUFYO9Ebvkr2Is3iGaAnYlsb6rIXePVC8E+lC0T5pPs9uo81Cn0x3H6o
	 57isR+PgL9yrJ84e7RywkYRWQ3yF40LfFdvUmPyZUCnqw3DjKTzoiC846vnRIqVAGKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttQGfxbZ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1384C606A697
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1384C606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttQGfxbZ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so5137375e9.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496828; x=1798101628; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=ttQGfxbZ8ASihGtznixrMrOpmsLlxx0o5TPrgbUvOEPVW7Avngt33vABtSv42JAZ3+
         PRW+L9YPbwuDFyw4ChTeDjVLyZM0tVLeCm9qZc1KtZuS52sJ8YmvpRfN8LVQ9bQD5Jov
         BKxswC/Yur0jkI43sqg39dKA3YmRRXkovrN5KIHcrG56Dkh1UeHtdJwl8u5krVgivgL7
         QDMSYUbRA6Ob7KOoQdq3FfZwlOojDIE+sZ0L4X3AGkYh1jhqwhYFze/lkzQV5hZ56hsU
         MtDBr2o1F7PD6Vz4FDPB7JqbtZXiHuuG86AM4Mdc+m62vCdXuO9s2mDr968MHElWrUh/
         5pmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496828; x=1798101628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=aTSRsGntwGKLg06WbJs2BGo1ZzFVB+ZNPc+9HWN3vOk+nMXa2dW9oi4VecAYsZeH0T
         gqIr1HlH/2esIZR3t8jEz+gg9IRLWW7Pqr2+LPaS4AV9/++5YUs/80EeCvCZJWBXLJtk
         V6S1fDl+XdeweWfwOq3LHHpxA788B7Do+fHl6bb9KM6oraisABDYffvhLbWUhGUWgi7x
         1dtPzc1ym00F+ThALcRQigzSEPjmkA6sQKrQFkYscXEG//9oS7uCB6hv1MQa8bIrJb67
         0NCyTTOxSwdjf/caStbB5x2BCLQ5G2JCuiEVvASy9dwcmhNUO01vp5itPkBxnXXFYmEu
         0oWw==
X-Forwarded-Encrypted: i=1; AL+hErFs3hDRynZmhdLFXpyrzsUDbAh4hJIwE4WRThwQLmQRYywfMWl4FHK05ZnVDPsFVSclT2cOqi9ckbEgvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHWjBJBRKng3USfuE6WrMi4ZeJLWEsIvnaOHgy5E/UHaRmkwyq+
	Y0lZzZAspREn4pM3DzafZHnnOt1MYQI7UtGSl7tkTh+KeDSRfYtCZUyU
X-Gm-Gg: AZFdTZckEUXpwqrAdGyZS8pA9JY+SM/ed9JqhvMtqCHZbs/hJVAdR6avYtsSEy+bfxG
	Z5D9FkfX9WJUfRb2wxRamJnh5F/DWUsKNOB65MYFYlN4FimqUJw8DG1dL1b48ORHfIfmTqOKjFu
	NWzpdrmkqAXxHiMELEotdpPfD72Ott/2rUiDlAPRx3HB3cqP4DDOR83k7AOlp3HPVrDY98GfL9/
	7qUO9gNTvmzPCq7zARxxfXqZlNTwmE/vR2AqKzv3tvmz+U+98PPuJJWQvd5UAztQAO/sqbUAWOe
	bUED+Akn/UuXbIsEDCKyVNWeuB7XdZ2efbF46fl44PRV785yLf3LpgKjLnnxzqCkwS+jr2mwZQ6
	8p6SPAH4vrhXJOgvYtGDDs07c09LJ3thP5d17mbea5MBIruPf2j6/MNhKBfC/pJ5dDv82CSOB6O
	ZOb4iSpdE/74RVIFVJU6WSFY6z3mTLU/HVw82G3dST4npjvtaWDJrpSEJdAEmbyLK+H20OcKFqj
	aKY9FAV/qpInM9GbxiUhkGEWhvgKPfl9oQ61Z0MKd6W6PL1EZ7DjsKaOiCgNZ/J0F2C0AjYR7V3
	/QznaLdGve9877RS9TDEQlaJEXmKv6eyRonvw0lCwf20Mp6sOWa1765P4paZu9Vp6Relpd50DQ=
	=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr20249415e9.15.1797496828245;
        Thu, 17 Dec 2026 00:40:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 09:40:21 +0100
Message-ID: <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register: it reads 0. The driver
can't find the FIFO size and the features of these UARTs.

Add a compatible for them, so the driver can use fixed values. Keep
"snps,dw-apb-uart" as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a96..417f55bc0ecab 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
-- 
2.53.0

