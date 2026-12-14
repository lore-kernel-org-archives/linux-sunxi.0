Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237747;
	b=XeAS7E/IAPFr6FPj4M4AVtEEpnNagMC1SrT8oxmHNBBVynhZWp4lj+FYQPrH7DCkGgKZ
	 jZaJiOjqGdmiDPHHsVbefU7M/iQmUSbkY4Pnrr0lE4DOlGPnoc20hbbu73EO3bt3majiE
	 JugqdyJC8gU+sLS2OSql/Ur+UaqMhHvtWr3tdQCl5VKi3YniglOYwMAAn/uATzpMVYYpj
	 dpvvWha6yF5gwaLGixhhwoG9n3j/Q42QLwAGaNfT9yMn0kE6Vhm8zEjy3ccgEZlt9OBzV
	 ERqBXkq6zx1evoM2ODexXfSacEPu+A8hf5CY5sJft8McyN2YQ+G88BriUS8uPPLKmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=mWb3dErzthGqdRmnXHeIvlI4jb2jvbNvuSzYyKDsp7yP7Ee9zVhoU59X9m5fbdWZugWp
	 6ynfhbyZVKyM5z/6+NeHXPGBaY2HNKiToZ/Cw7gyK5OpXDnmxt5UOjb0K4g0GDEOsl0xj
	 gzt7HlgzJ1vYviQ8mUHcNqfVu3uU3sFC2Y3DOU+oTomSkJrrU3XB/gFaYfolVboXZCg/a
	 3A3jjsNVxGUoaU+nkRndB9clRCqFJ2i8UI6uOpVbo9iNr8p+rE2N3F0rBv2xsuMZOnp71
	 7FRM5Xjcsqq7zZ4vbS2bkBS+nwwSqlzb9R9vz51iyEtZRU/05WRO7GMyj1OuGNhaEeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GZ8/85C9";
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17994606A32F
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17994606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GZ8/85C9
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70b875f6f1fso4172489eaf.2
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237745; x=1797842545; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=GZ8/85C9feErIpabFl+Hu0yVcaBUw1td0hAungZpvGNBFfmGXDt112AyGwUcvfPzc3
         Cr6ts1eMuQsV9VeVbBQ+02e4F3amhw+j9UfLez4kAFSfBYzrwZjNyJhwVJv96NDFTNRr
         jRVDonfnKTZquqJ0Pw/fmDdFStJgkQYfSTDnNXIncuDC7rst7C/qrXNEnIimzE78WqnL
         7Psu4DP29RE6iCgbrF5CdPagvKYpXW7naZR0VBkVywkjL0+QeG14Yp2+xTj5U59bIcy6
         mHd+/Odj5Mw/lnpB1REpic8rJWN6mdXrAz/oj6czqZzbIlZF0XwB6XfdDD8qyivnAipQ
         tEyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237745; x=1797842545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=0J3/nrhUzadq0pHYA0YEXd3ZS6L4H3UNqJBDLc6JL8ry73BKNsDwFm54BSfGIB170w
         +oBZ1iZt/Y7S0oPoX3pzqL3CzNRm0rCHRdj9BMb8qhaqRIWakBJtvg1KSD944qgnsTIf
         wjfg5AgHg1rlCBkrD0JTVN/28A893UnbSyhZx995Cf+FDL9slHIpCjKX2zsZwR5QmSfL
         ZZ9szt+wl4yILbr8MVHH42/kselVj/jERztsGh7AM+bTj3yjNmUJRzKmzffO396KgKWU
         A0ETP9+SKZK35aV4MfMNYLgeYlc9K3Kx/b4nM1bUeLjWIELhL9H/5T1Qxq3HJl3dmhOd
         fh5Q==
X-Forwarded-Encrypted: i=1; AL+hErHBQVI8xisCQG66CbTbq6PBqUMYCQRymt9WyZrAmxg6swmCuy1UQ9+2YkvgN7FkI090u0+o8x4Rqjdfpw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/yzJZRE+eJPZU7mYVd97Oj4GfiJdCSADhpR8PRpGO6+KraO+J3
	Oz4PQFLGw146LrHVgUBfrApuYygFDJR6aaUC8cJNAA6tQMQ2V5yGsqWz
X-Gm-Gg: AZFdTZcFzoJLTvTQSY3aqPgHSM/Dotm8v7uCttfcSyhvlptSLcO5nR4ozqpPv9FedjR
	ICcxxIMnj21KWuF3yoLeTnoKTFKxL0jG9dtue1x2lXgUTMVhydAPyNS48Bey+TrIpdJO3cy+tXx
	wliCuboPe42yiFOdBtbHyDFTLIZEFdsnWacHGEDHYHxV/FNkMqJzZ154v93ESZiNxiSGlYKUdQO
	KYGW3zsAq/+9Rtotgci6yQ61mhe27ck9JKImoKJTvW7m+LVJ/cSq9NXJQetCWgd2B8d0SthF+xa
	j7O/1g80seiUGhb+q9dwaUhLJuDgJaEevgZ1DjQisYh67E0FScC5QFwiEDyCbrjWRh6wbb2kbH2
	5Lkhbrd5cgxZyx3v7zQZM+Dw5QVOvCSkPyO+5SnNB3G/6Z8ZVNlHAaGZDQoRAH2b++s3N/nMJzo
	IfIK2qa4SYRvfPnf/+R6HZd4pPPZ1041XaTzgxHZVLKKT36SG4phlUPlvmM1lN9kJS4mz5F2NWN
	Q4Fvcu9+b3XQHswnCMdzkEpQqfxLGZJC8WtbgbTPQNbkg/pucdmT/1q/iCtSbMpGJLkhYiSkuBO
	HNRDqUfO2a+Bgf7vSdLuVN5umgHXfrlaTs9mLol7w4nmmVNYKCbz+4mLFT+hj/iSo8xu5Xu7wJ+
	JqQWVbldWBYbW/Q9CVt6nVVVAkAkEf4Ezpfg2wNyYDvRn/Pdgtl0G7Jq9XADQbmQWdhZzj3d81K
	CgQoc8XPCh2wQDsr/Nzk/iEexv3wtApZ4QLf4OvSNqR5eBcp7588MgpMWugc94DZjpcHS+QLuoG
	2aT
X-Received: by 2002:a05:6820:1ca9:b0:71b:cfa4:c1c8 with SMTP id 006d021491bc7-71c5fb845c4mr6911301eaf.38.1797237745151;
        Mon, 14 Dec 2026 00:42:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:16 -0700
Subject: [PATCH v13 01/12] serial: 8250: stop at the first unused RX
 trigger entry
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-1-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Writing 4 or more to rx_trig_bytes on an Airoha AN7581 HSUART
succeeds, but reading the value back returns -EOPNOTSUPP.

The HSUART table defines only the 1-byte and 4-byte thresholds. The
search skips over the two trailing zero entries and falls back to
UART_FCR_R_TRIG_11. The getter rejects this encoding because its
table entry is zero.

Stop the search at the first zero entry so requests for 4 bytes or
more select UART_FCR_R_TRIG_01, the 4-byte trigger.

Fixes: 92a8133c44de ("serial: 8250: Add Airoha SoC UART and HSUART support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0d7ffdedf339 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,7 +2993,8 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (!conf_type->rxtrig_bytes[i] ||
+		    bytes < conf_type->rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}

-- 
2.53.0

