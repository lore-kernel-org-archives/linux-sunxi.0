Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533928;
	b=fZPLIJHkMRSj3gPDSIIkEZOiGien4CaUeyM5xA6eAFCF62ZJwpFm+um1zBZvGHXMLkOA
	 IGwUBjboBIUivUdfBumNeD7hDnxNBzIrpPjY+mcOjE1TJAB+m/Dm7HHqGq9QltRG3OeJA
	 jrdf65CV6LEtytFV3/rvd+edcl9fKEbPN582IabHDe/iLhVfoym90Uqx6s9PmhNKBKGT9
	 4DbFGj8MHCJk8iCLKeX+ZAJuR4BUYUteX6FUu0Mw4u8klP2OjXc2NzF5Gs/8MkiKoSpZ6
	 s9S3xrUY2zD1uAJSIa0Ujy5ZheQNCfU4TLcgXAh2/HHbM6Cvckohvi9qACpJ1hXBL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=OX849CPsYRdP+RozWHBy8PzcIyLlne4PH/8KwqVhWPnB0Dzy75iqw0xr5cHobIU2ClnL
	 vAByTBX3kuoBuzywwOPvEnbCvH8s7sgS0m4A/wsSjlaPsEil9lqhRAwRVezrF/rvoJ3wU
	 XY2xwtDPEUgmXA9RIxG6lp27/FtPIAEmdXXg/tmh42P8YunzkW2L2g26+pinUSJyg5HPd
	 5gdfIIkBe2KVaVK7TMbKV9vL0P8a/0gJiQGWqrjkPH3R0FvQt7sGcurCjX09IuAIagmQf
	 0TkCu+zXVMyZgAwqRc+PTojrK/gYhG3sh2MqyZe2kMcvjjKiuwZFdW3EnT9NbYCsKwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kK2KPgEY;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C904A606A6BF
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C904A606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kK2KPgEY
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71dff013abaso445971eaf.1
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533927; x=1798138727; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=kK2KPgEYbXVkU+QO0XDiFY2hw32QIDGLXV1VtCMWjxq3WeewOPhwPV5RYJ+8MVAtM8
         6S7h73PJy83prsC1BQA3EMFqj5v0dYGzuFxQaPlg4xBMVUE6XFoRtfzM3GXFK5q4C+iH
         WBgPoyYTsic8vobV6ICM1HJmNrbhMIMsYfQq7tuU4D0/rIDVrqUT6kB/a0TdQcCgEuQE
         YIo1If3e7PgJbe5ZsEOYs7dG7Y710jCIPUorD9htwLzpGCqJRieRbw4nyTr9xhA14WiI
         weHKVzHVnvhIIP5h+JQeZDo8iUCBmwnLCgx5V2kmaBM47lvw85nw089JH0uoAgUbsn4Q
         W7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533927; x=1798138727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=EUumV/qmW5spvxwrKcx28+GocwitZt4kTJhNkDnOR5jgWiFaroymhk3qAZGKgzTK0i
         6WDVC2GCSMYA0mukXxDbBa1Gc4b86vD5peDllqF2+NrDY4yrYsdCFeWvPXIfMXrLX1vD
         fs3PQP6+vllZkNakc7nA2X2/kDlshl+grEXaqEOJbVfsfWdkEfM3AwDBBvs32NwqdZcu
         cN0Dw8DRw3W7VG1Ke2RnFUBDVX3NJsR8C2jmdhK/oogXxZWUbHCE93CebyAlLGnmSWOm
         BVvzEfCp1Afgr4CwSZMbhE6Ti9XCckN/SLgX4s0Y/yLXhQ+JRs1vHzN5a85+I/9SELLY
         +qwQ==
X-Forwarded-Encrypted: i=1; AL+hErGNc9DEwXd2GxxYPRGegInISjXgQw9lOZr2UWphO7xoXLbmVCU5XQWwhPxbeBoHxBPfud5Vg9xgcMXjlA==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1mebKEx3FpeHMoGbzS/Kvd5Z9QpxnqW37RklQ/xrvrPLGnicG
	+ri2IYcRUVedYxf/4S9SQfPQvkeLVk3/C94a4nK87smsYvPgxXJmrnn+
X-Gm-Gg: AZFdTZdm/kVzxCOsJfGknthOX+bs80AgIM0ka3mDGwva1hOXPd8nnBvTcGwzceZJFsJ
	npNlE/PfukIZHfuQkYhmWZ8AffTg9bzL3C8IT5GeID4xy+FsDRDubuHcVa1auZh1CaFoocVDS0v
	o87nceuHwBe/HIbCE/wNhIL8DA1F9Bges/qv8akKpO5O0hFljJIxYAMCLQVvsmhGFqaiICEJ4/z
	yhBlD550U6cIdHBqH2A7sx/NDI9/A4+CeY98kSAVKMqlMm3bDMcDZVFNC7cIFHM3MWy3hefNXAU
	lYKQBqhTR1HPGOTaN3NMtpPL1V9CxyX/IWklkt9IbNhxNXtr3g16Sxyd5JybJgM+xkDUb4dwVE3
	cyTnU2P3+jpzNNsxOjlIZW3Vfz+OujHavt5eDu1XNLsE38N4Tw6HpbEMWngO5wyttrrt0U1Hh3H
	eaj73Mb2XxcPzFFjGlYTkIo+XEYWNMqXQoM0RXtVuabitNkcsDsIOX4PVUap5OYdm579kqJEY50
	4EB5l3+hKL5F67E3q8nNeup3Mrc0wWtBPgOAMN0HyA2HQsk17Az1aCBnz6wT0nT09DOUoSqss3j
	B5Fo7KT8m8b9+Mjxi1S3m1VZ8ES28Sdx/O2O2MpQ1X81w9Gqir2toM1i2chKF5DIaKm00zHCISg
	8wi9jo+vZfpU/EGdlBRF49BpDKXcq50szLeeCHzq/PijauOPhuHrzmzLl53jP7vDpU6hw7MRwhr
	NupdW/DINk2KEsot2rmw5boigeYfvzfCts/Bc18e8kjcPaIl6riVAbEwmtZuPWX7Mg+FNMsR/9F
	io=
X-Received: by 2002:a05:6820:1523:b0:6dc:a915:335f with SMTP id 006d021491bc7-725dd2acfb5mr1983439eaf.88.1797533926860;
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:37 -0700
Subject: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a9..35555f3bd309 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

