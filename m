Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391749;
	b=EXP1xMqe+nbQFSPgok+XmLWkCkZAFZ3jET4fn+Lz79BsvHaY1voCQd9WXED3x2T0vZTg
	 naW6VVbpxPdG4xjgsE9rdLC0v+lQXSWeJ2C91WYRXvqhdTR/bkoM+xIKJXoLaxi9tP4iX
	 0o+UTKYJjIzMtmPh1BQptLXiktrH+vMeQhjC7f01+LJVYtQvOujCbiUYoRfml5ssZr/d2
	 rMoUYYQoMDkBPAF/44wmVe0TZFLtSqgUsV77rwERIQjl+WClNjeQ6TLamWWhDNSve1Kp9
	 Y+45rpaYkoApqKkLgdb7RJ+wIoVS+Lz4VG8FO/RKXJYS7kschbg5tZnY74SAjyVvRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=loZJMSrBlpAiUcmQGLJoytv4n5Xjufw8rVo1YgsE45272TygFr6eMwmZ86h6mR4K2p2l
	 aarON5FPqaGe5F1z8swPblfcpIQlT87E4FLejAncQOwoNfOTHvls7TCCaYhS1o7oTCQmP
	 TlR23g9B+usCH1+K4SxJx8hzdlXXDoOBp85W/AiPKNSlPXzU82p9pkCr5dNJ56SW9HsQQ
	 iTT39hKkpayMSwsh0x+K2kCC/02Gtbdt35T1cgnwEXhBk3xKXqSFSiOhzxXKrdRBQLNN6
	 9qJ2DpkKfGwmT/WieTacvFqm4pbdoSBTRZXklixlA8VrsUjUFQ+rNPeG6Tdf8qLrW0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayYgCq+x;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB08606A32F
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 03:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayYgCq+x
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-864b9327831so836077a34.3
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 19:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391748; x=1797996548; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=ayYgCq+xSDWVq04rJb1qdEqBAK5F3lDUSjoEK68kuLlijgTi1j6OUU/4FllbReapmC
         l+FFehISAuUQVa6wCtOnSbfB6QNzb/NrVWfbUJXa3A1F85GjheIExZl1C5weYSM8owqF
         Ga79WjMBg9bOIvvNYwv+3uGgT90Y4C2diVTxJaHQEOOsz9fuZva40zxI1HA7zLzk9efu
         r4fx57nE6qkCogZKDujW/wg9ythGtk5Ahfi7BdBBaHhfxyaAQ9tBuGy4JExX+fWhuQ0Q
         hlcv9dVBphCVcQI2cW7NQfNvuO/gguf4LkgzX/UiPknGmYW2AIXhi5CcjNLRI9/+LSmY
         wDYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391748; x=1797996548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=cwhKOKkwMNlJQSEk07/2OIhx0lbUk7Nhm4kqdB/oLi1ke1I94upkly/GStcp6UZzu8
         qPgcRX/Z8gYQFfneAM54dZM/gOgo+pyGbPzWwTwAsWcFTb2cYC8DtiNdaWNKwQ6em+IN
         uBciBtW9ZJmB5Wk6ThnkF/+KlHNMGBHl7G0jWXyv88w12agiXfbTJK422BI+8y5tLY3T
         6qSOBA2KJ0P8kEjUSu4GPDG487Z/enMeZjEXUgaVsU1iwoCjH0XVDsBS/C2KI+iteDMw
         sl18Ze52vjwehWvAt7rwbiIzs6iRr0d+3kzvw0iAgK5rBdWi9lOpuZl6bbuBWvNoDGx0
         yf9w==
X-Forwarded-Encrypted: i=1; AL+hErHDWKexZJZgask4ayPj4fvoN09rmAH5PbvNFGGO4l9TQefHp3maF/XuOifKf1vEUSZKXTS/XrMRF/I4MQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGTWN/H9HC9QjU2f1UUWjXjN0b1CXAeh+Ydc9hPQsUPiGmO/mxe
	WezaN+demqakbC/K2qqeQozL4TyrDflgrALfTqh+stQcKL4iivTiLSJ0
X-Gm-Gg: AZFdTZdqFn4uHXV//UlT+2SmP7fNfd2bJPMPYxJhqHPkCfWC0ChN5avMrrOPmg/KYtX
	ZuIPGdvs1JZylwgLLX3kaXBJo4bwJYVmzmZyJpR+pB1vChdXd1Zyj9P35FTEqFDOzKB4evqHowr
	qZwJZyu36AWsHTuPHAviss8X8KUdCXr3fN2WhYJ8zCfXnlPOoUfdJ7I3dWbsTEK94c+jdNerMEa
	W+gII5MPOpxusEHVIcWZTxuka74MBr8bj4qG9v8aOlNZWYHNQiOqOGrphiBs56oCCnYQ9p9SoXO
	CHbj9WbI9e26W2gLWa3syrJpTSjICXdlqsGTTvbHRj+S28lKNSxuY1qvlw5c+gKYdJSeRsTLz/i
	8BER3Nc20u93uPd7Hm0kk600jJeF8g5QfN4c/UCXygqry7/LFw/cwpMnzkbMJ+3B6KsmZsJJWEI
	2BB1isLaE0xHSHDlLxJtnnRt5lxw0VaGI+cIYOREsY74rST7RaHA/1+jc0Ezwqru0QWIhVFI/ZQ
	k3n1BOk0ZuaCmw19Nw6pdbpyPlKdQK51aOuWcQSrcbq622rXo1xfIiPcGw/28ja2iOAuO/9jAy9
	FcNtQb/sbIbDW6s65H0x9wKqegUPq7MVR36vfV7aWNBwHNHgrTyf05ztQ8hVpgMsukM5HyeRuER
	he7FMZ2BgO9qFKEFUIdSlh9n3Z/Yqv8ixdAJV7u40fZ4f2q1G1IP8EoaWOdt9GsPMR4fyQD3IRS
	2p6Jy0OUufWB/g4iiNrCzjSuWs+ezv97FCfxP88hxc27l3EftGSLC5o797zwmU3mi6SlZZe8wwg
	6w=
X-Received: by 2002:a05:6830:2b0a:b0:862:b4c2:d179 with SMTP id 46e09a7af769-8661ccd8387mr752184a34.30.1797391747975;
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:58 -0700
Subject: [PATCH v14 01/13] serial: 8250: stop at the first unused RX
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-1-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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

