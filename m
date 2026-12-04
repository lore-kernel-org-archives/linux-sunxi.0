Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380154;
	b=ofhOgOMirZylnrZPfJVRO/GhvilRET7sVtRqmZSRB2b1hDFNCGFmSZpvDawUZu7KSXR4
	 trXZQ61BSH/Jwi2viUkhfUhtTRhuKP3PmKoYjGCAkt8CCDP4tDNdfSdWsBJfocslSHBU1
	 zJ04mpxktUF2RZTwebfCbyDwhkUxTZS1OXR4LzrTInuNFStFAdLuEIfqg3VWvS0pUFgFx
	 lmojwxvUVTy2IqC2WjIF5xWlOpOIqNAvOpKc9CoTy87NRZ/aVpzhR1ycZ7Q2S0PzbfBSq
	 zgXZeNPqyiQE4dHg6HovyYlS2lTie6sHesw6eVJUebBfKFoGFQJYy6ItAulK8dJIW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
	b=0s6WRjS9Zu/qIX09nXjXl4OX9njNFMoEIzzxXAkATf9iJ/gqwOoxsAcWQkPF8ZTopZZY
	 KhPn4Dp0EeO++Kqh2m0SbweJ0FspY3ZavZCw78t3VRz/7o/Se72Qa38bxlvaODoWtqGsz
	 CvNZ6P1EHVnB7kjVNHZjrAeAu0+jTZVNMLXRH/kC46/ewqFrqORfRAxSn3fCllk1+0NHo
	 d3zymOpM/Mm6k0KisBLzGqi+i75iZoqiM1lJOPvudsKWfxRy5ddDhU6POhuDKbKsr/e6T
	 uuPXvUirh0izt/+VcWnzB7tXdtnIHzmsZY8dMGqc+vHr++4jE34LbtPIMUR+9ZH9RiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iM/Xjb0Z";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD69606A339
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD69606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iM/Xjb0Z
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-863fb92df84so191326a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380153; x=1796984953; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=iM/Xjb0ZqmEYjBzO6IxLvb6K/+ewrsZ6oJtUiPEF3lmk6ILfIoUSDlugVI9zS8341C
         MqMEcZE71UyvYtisaig6V/3MbDoD8guVDaCl1Z924FMpHKfLpIrFVm1eGafeLqYCNuer
         IziPCEU26Zm8Ow7yACmtzazF3PYTyUUvHKBmFMFOEybJCDksqtcjiXumz8euUPDMML9L
         72HznuMnhRhkHynaMd4j1jam7+LMH+TkFJXzjTpaDcUxJDB9Ksws5MYKg8xUlS+Sqcm5
         5ig1yvH/Y3z6Xc9lltSY/aRXwKF1ZkY6sQG+Z6eQzhbiH0qi7fAON3hTiXu8vWyTNKEA
         oGgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380153; x=1796984953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=Lvt8tvEwxdipTO4CDLpj1kwyeuA+cWIq+QfH9zgFRv2ITuOpoA16wjIPevJcoXxRfA
         +oeo06BjbZO1/f3u8GO5I+XKE3zFKPrBzp5J/pqItEGllDKjsiilblXRPd4gzpBVwPAi
         d56eShegR6K5I5bwq7P6KWfzxItQYDClFA8/kdHVFKhCVVwE0YANKmdWvJLqf6hY0xqO
         L0e7nTmpig0dUIzQTI9gu3QgfF6pveQ0XOSLK/J9OzFtV0X14WDD+hb9BWTKYEL02R5K
         jgbcUvculYo8N/K6e9WI5T8cFhLxe5F91almO+bBpoAR3WaVyw25qUBcbKyfFntckR6C
         uYbQ==
X-Forwarded-Encrypted: i=1; AL+hErHwPYuje0f4KoGlmP+95Cj48gJ50iBIEBxhHncmDYiC+0rHC8UbiJFBnyjWI3pbJzFWm3iReGEXpa9jGQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9YhdSDQvZmUaARtt+zm/rOs7CY/svEtciWKV+HxJcl1bvQWqpT
	UXIUE814ywHQ00n/AkPk6DpuDKrIgqvDgSfWoMMpYnI7fy+kxwAqKZYk
X-Gm-Gg: AZFdTZdTRVInfAe3ddHVJdJxR4TMqO2zunKDIPWlZihHf+kVyyQlcwPaCCxQysgHCHe
	H/JqvgQj+tr8Krvo0BjDJCvqzDGakspCtIMkzl/4L7EbCiFK5hAoBcX0+B1KgWrfca+IeY5vn5F
	xCInW4HGaZ1pbbzLBCxCefZygDEObrtwap8JdRXGXq4ITCQQEAllyWa86c0zKsmY58E/BnCdQ4P
	gIvFqdbR6EqKqBY8pc8w8zqatWYT5qnGy8u77SNVn4hj9b9joyF2FXRNPSPKNHwMfl1Lb1HQLCs
	YwdrhWtYruTZ31IAEeO5hq0zIg21xvgBaUsaUnyK1sfAJ+oSTyld8L3z1DgmgpeFpwoS2I0pvwY
	Fg18FFUTPL2aQi+4CtOW/G05pEs4Lp3Q8sdXlqubc+csFZNDhumHyPnII0sGh8GMxsBtEhTzh/D
	EKhNT/OUOZVdsc6kSEvADUaSEaXZ9EoUMALa4s4wyO3bKAmMtFlKwqcU6D6tRtIGx7+Pk2SUnEb
	qDWFL3AI3WpIfCxnEMRVIb9FgNgLbYijZyqufbch48mj6Hv9Qp75WUjqsZClnDXzjmmtqdfrZKR
	aXvG2lv3KTN9MxjND8n56iy0X7n11Y8BqwOwlslhc68JQX6LyYPvqrqm+3V07CnVVk8KUSBCd+I
	IXO3PcB3JWkjA+7TpP6Yr0IyShw3tUZ/BPJPf1dG2ybuj4dvuz5+0Z/cHwxtiRzn7xVgF7j3JM7
	+DM+MKNDFZuITe+f/sPPgIsrCd0m889OYarZ8KWQkl0WvQRNNkGDj9cQ==
X-Received: by 2002:a05:6830:a8b:b0:863:6af3:7c32 with SMTP id 46e09a7af769-863f89fb776mr1540834a34.29.1796380152723;
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:50 -0700
Subject: [PATCH v10 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-5-1a9fb4f79635@gmail.com>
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
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 73bc9e7ab703..d87e2b852c3c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3152,7 +3152,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

