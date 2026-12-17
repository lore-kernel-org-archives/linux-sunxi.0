Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533926;
	b=NjSGuc2W/ZUPd3LiBqPD5yfhBcDaT52Y7uYb7nnTCDPeEYirYzvGoSJ9mqg1AWk0WWSr
	 sWK6LZIuo30QV3S0Km0EEHlRUcmbGZmCZ6YN9F+vh2dwZ+pz9CNvV0dSW6EfYEbBKioAQ
	 3yGg7nTmL+NCNyTNsAmLclkLfu61PC5RURNktSH/ZbftJia5Xdyja1Y757Pq1kHvClGoe
	 XP/QeEBLjA3vqp7h8NC7vTbw7pTcStwCELxPVuHku69oBF0xAPjDVdpZH8HiDX6kHsqNS
	 iTdZYmbubLPpyPAA5RzjCldM1PPncUry4NHx83UlRDaMKpNLklyYGUslMDPFlp6oWhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
	b=alCB8RIa6Ls7h9phUiWaIegHpc2PqZ7JWj63gKtAg2dPSgXzZXrKK62P+gzHtbgZG1jc
	 NYO3tWuDE3LB1kYWk2nEkR9fa+66rKusfWB7uhlvsvjXKelx2K6Zi1miyULi1pdw8Mgkj
	 ISJx02QEUiGLasuV+vhBkzOWDqccbOHp0UClHLdGIV1w9qzMpkQcBa/SfWjIGhJNMK+Ja
	 B+J1Xy6MpkfJqUMTepVRZFuL8qOosWAP4jxL2qpiVP/di8fEANWZErft3Jl9wUUBM9uJk
	 CmmJs2/Jh8DaPy9eLysDTiyuCyTIJoTfjJcRcUaFQ52QRZ8cP/bMVJ45NBNfy/AQSbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kd7hy89H;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C380E606A6A1
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 18:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C380E606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kd7hy89H
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86473d9d91eso510236a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 10:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533925; x=1798138725; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=kd7hy89HOJe9xsDYPoQX6yYjjUsvwSq8A7TL2/TX1AJu9dgHygjZITZSPCW6oJmrP/
         gsJ+Gav9WfiIUJeACtGF1jpBf3laGB8l8VDc2dp6ggpifwqcDXdEe057BB7DbEp0C0gq
         DhAI34KXGA2XFYSKc07wz675Jud94EsDCAYVpBc6D9tU01hM/A5n7I46HYaPkz/YdwuL
         Ig4bTz8G2ZrLU8u6i5tuRHNck98zBreQ2OoagiI6yE3RdK79jXeOJ8q/m9nPX63nFKfj
         z8Y1dQMegpjslY6rl7dOz07xWeZU2xDKLzv2DTtxw0kR8XlVTmNeU6lTIPjuv+g1SSAr
         ePuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533925; x=1798138725;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pBgiRByqTwpNhrMIlMsvasf6ZzlnJhO5uL8Xb4PQ+/4=;
        b=oG1Q12IwQemNU4wnXTXZiq85Ky9BRqZqIm8XcfPIIqWFHI5geUkl4rCvJKyY5lPPo9
         0L6Sc2y7VqftbDd5pHw8i/2MRgu8TdLXkMKo3S51tyCFBcO7asCUcdyxjz7ds4IYBJzz
         wS7jOGkhXAckh/iyqnhQD2PlTzqov6mLKWNUBmlyhU6wzpDcUk3O1Eg5cbuW476qOkC5
         /HprxUkZm/L+0NixMZHqctl8p2lgkDs9IWV0APyKibUxykYo5IaprK7KddRq8XDXVh0I
         3HdmDneyaReB44iKpWESvEh/3HjKRhwGKeaT0cf0H3C01lXyvh757IMystAcTs7kHhBG
         yvUw==
X-Forwarded-Encrypted: i=1; AL+hErE7N1fOd0gj44D5v/BoEVMAjcPaoc6WH16G4oXVLBLNfzAsMFW5dEG2s+hbajD+8WV0wLP/n7Nkfm49Lw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSEOJTDlP0b1m6i+AGB9Qz5A/1MTDEM6g63hv5O7atjrdk85Wc
	oKB24kk+sRBce8w9I4P142ti089oVSw3QrgSncotY/xdV83U/x3zckOI
X-Gm-Gg: AZFdTZdaMDKIRF30AcbwYmRCYPBBzGtOjAgyHw+OjYkTyUkG/yT91mBzLc2uAdFzxsZ
	o54uMZe6aoTnxwujpgCvcXUBcQG6RPtcjQSLPRmVkaZneXf7C4VLBOOGw+ty3qhxCzi881rOwMh
	Yvr469LyJJiUYjDm3poHQxS4+9h6MdBqHfQ9HD2rWfKVdF5dySHFvZVVR6VmZvaSf5EaC+ZfHU8
	llz5ly/TP6pg4Ly4rr5mahM7d8ZD7aRx1lDd3ptbUTfcvQraXnZHMDPFxPSL+HALkga3QFZXDli
	aIKhwJlv4+JbdOYwkmdAX1KFiYq4ZnfBUnLk8DSXStmVweFHBL9COmcqFlFyMbn1hq1du7yJl7G
	a1aZgXx8ZdAyrqKePhE6Ok0VzjloClUJt5cJdD7gUd76MlP4d6pygI78BXoH37gLTiBmXC5sDvO
	iirazXTG9+B/Z8CwyZpQwWXj58jBjaYov/RbNfZgXhZOl7Y027Sk3lvV8+dFMdP7FDMx/isdzZP
	IpLp3VIYr7OpuHSahY37IOfoNgHHZiU7m/bZ4bUfL6Ftakut/YMdw8+k5QA25B8sjT2zDKNbU7I
	xAr9LKXkLZMc4uTkhWAs4cmKdc50c/Q9uFLZ161lvCf/0pvj5tCQS09bjbTiub8B2hRNFCXXLVp
	w1ibFjBkbmShlATpsIsJyZj4dvldABm7CH46TMH31XZ8ddHMsQ7nKG7QcZSll0l3qXDYwjejAeS
	hui0qsUd4rl6nm1xJCHGE86jqrgaB/CkXMHkeIpXihNswpVTd8ArorNmJ60THBOT3uOBeO7izxG
	An5h2rE7k9scP8GsVAu+Azb
X-Received: by 2002:a05:6830:44a6:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866304ab077mr2150345a34.26.1797533924667;
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:35 -0700
Subject: [PATCH v15 04/12] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-4-61903c94db4a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Only select the group after identifying the port. The serial core can
still register a tty for an unknown port after the driver releases its
resources. Clear the group when reusing a slot or restoring an ISA port
so a skipped or failed probe cannot inherit the previous port's group.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 drivers/tty/serial/8250/8250_port.c | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 2b221cfed8e0..f2a400e9ede3 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -835,6 +835,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	uart->port.set_divisor = up->port.set_divisor;
 	uart->port.get_rxtrig = up->port.get_rxtrig;
 	uart->port.set_rxtrig = up->port.set_rxtrig;
+	uart->port.attr_group = NULL;
 	if (up->port.startup)
 		uart->port.startup = up->port.startup;
 	if (up->port.shutdown)
@@ -961,6 +962,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	/* The fallback port must use the generic RX trigger handlers. */
 	uart->port.get_rxtrig = NULL;
 	uart->port.set_rxtrig = NULL;
+	uart->port.attr_group = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 791100b3001c..5647ea54d585 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3120,7 +3120,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 
@@ -3152,8 +3153,9 @@ static void serial8250_config_port(struct uart_port *port, int flags)
 
 	if (port->type == PORT_UNKNOWN)
 		serial8250_release_std_resource(up);
+	else
+		register_dev_spec_attr_grp(up);
 
-	register_dev_spec_attr_grp(up);
 	up->fcr = uart_config[up->port.type].fcr;
 }
 

-- 
2.53.0

