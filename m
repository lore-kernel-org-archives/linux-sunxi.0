Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380152;
	b=v2lONJIQARmdOMnWftFB8OI15TsImEvMRa5lZPU0a9FG3IgJ3lpm+dwOVmYPnWfNYej8
	 IQaGbuQzOJwOOxA0vlceNrkKkjyMQDjEVBclQcau1r8pJ8GD3UU5u7GeEuliqhQoweef+
	 3e7IFxricA/aQUwQhpKUqWTxM6NzKmGvDIUYq+jEn8VCF0iz4pHTX45TSZMjqlgaD/WTU
	 xuP2RC60JA8hlwExYxnd9Ok7VFKMAMmjhCkojt9SkM449ld1gO4NgQ9qeQQaVN/gqx9tp
	 DAVuvymCGfldJt9MC/kKcs+KKHc9IC904TzriEYSapAgWt0DVvKwe5P6yLeGc3BMQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
	b=BWWLAHX9UGl9GUeX74MppnbP961OWfiiEtbr69r+E6kj8m/VD6ESgDKyYGjyyqyvaj9Q
	 XBQ7AF21su46jcGCA5jIkLnb+WaDLWoOBqSmxgMwgiVlemut2SDKxzOloayg3jvxuwJT+
	 trXEKsBgdhx1JcAF1t29p322XTJyxmerpiJWOW/VSU/iXhPKUzW1MewwkOpl8/yhtAUsZ
	 SVIxWLK7D5+SNCX9oDGjKVzA8+gk6wVwGk4w//Abw/iGQjV590aOFdyoqPbmKDSaZ5zcu
	 75qkjsZKa0U86d23nvwQ3qGIOWWy8MiGpHLes0c48HKUtFavdBiPH3JFn8Damwm0fCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJtSG4xw;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30062606A6B4
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30062606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJtSG4xw
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8470d7d430fso427932a34.3
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380151; x=1796984951; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
        b=eJtSG4xwAtN7BFCxfezZXvgzDBKFSQrst+JLs2CCHlDKD1IpqJMfkx8BQUEka5jNCw
         RavpEEPEBSitFuMI8YwS5jRA1guW7cqbP+fXxETZpkzghMm5kC1tU+zmI2KPJKvpKx5U
         3pSQ/rNc6KMMAh0dQQX0Wmb9B9QzcJA3kKA+LAm++MCz5tIQ2Nakcz97mHvoHfltM7f9
         98sP06xjFxFM91VHO48uE850gZrfCETcFhq6Y6omqz0rNFOymjgrhazLEMYo53DSkou4
         mDbHF8kYq4dwP+Kud8J/bINXbgzB+S+D83KgfXsiiOT+kaCD7k6N1yohD8Q2pIEsxM0N
         2j5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380151; x=1796984951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQd2y5d3c9Xle1BZoXd9DRgnl2+Av/870a5uei8ZYeo=;
        b=FgO/oP+smfYqsM1vYBXfzxLRBLQqxrCIuQwi61b8VMkJxto7hyL4NomqTYH1j4r3+O
         fZIYn5BVl0BNf5ftGuUsi2wGtUximO6HaV6am53ss2Hc1lEp2ZomUlrV2FjtoGXXhEXt
         AG7JjBLU6pTSteom34VGjviB3jnyTmrWtZBgZu18U7/9OVDg+PDjW2ZLMjvvyIk+l/rG
         WRBvAxNsvMxui+qdlt4KjukkYXDWteexcGXZOEFSqpKS/8Z3LN1Q7hpbMotcxM7A3iDO
         mdvTqMNbFLenJEj3QUIpjI4gmEz1sLDS2GofM2M0C3865v12Usyu7x3iVkR6rclUGZVO
         xvjg==
X-Forwarded-Encrypted: i=1; AL+hErHp8c+NxnjS5ec+6kpiPLh2Y13GNMjeWrZzEALqAT7Z/OO6eYezKLwTxlMQlgR0ZIRXdtMccHtWnoNmaw==@lists.linux.dev
X-Gm-Message-State: APuU4Z8jWl8IpBGL7EVoAOIOonldLruTsW3QqHlsiY/ZRoU2UK9nhdAC
	yYMpHGtBwB9VVDXR1fDOIch42SLIKK7QkHA5SDQ+lUDMbkcwU4w1Wb/J
X-Gm-Gg: AZFdTZe6cLBSNoZDtsfKREiZDcQvGeTsMP54bEOC/OZ7CEfM5f41J+Krkx+TSSr1hx5
	tAdXcpPsmupNztrsRao75gcZrnBTlqp9SGAZU/wduo7CvUO71CqikJZBDk8pAl5/uY04ef374ij
	n1t3L5QDoEu3pCGr2CiqVbq/bXLfE653N7tt9OAqWw0Y8dqDl1zTRdGUVj70APkJgfQ55+/ijx+
	AbN1YQl/wun256RFh2QYQWiEfQbUltntRUypDFRhtyqpktJP9kRIG58Ti88KiWswJ4OguQHCVqo
	NGw8e5JMEjICkcgLDTHUhwYcVDnmFnKUPpECjOSpnUR8WthoG7kUJUE1/zbNBIm+dXTYGrp4qu9
	stYZvNsSUayRIvl1AVqnXaBio+wmmrDj9J+tjFX4DVkp/1ti+wTyAWDDP5b+YRvzJIoub6ZF5W7
	6Q8zqYooHFKUFDYoKavHAOB0OAahPZs+pleTmPFi7J2Xm+kVVb22jtlPYLm5HD+wIgngmW2k9GA
	9fXi9GOiABhy5lrMEt5XI3ihTEuD7sKB+QCkjiW7Ov1xzKvQkOP3rfeI7b8jyVn47IKQcku83qG
	8L5P+GKYHbAd4/jpk9H59tQSF4zD/RqgbG+gGi9thf/OxgkOvF+dMPvMaqVNGTsQEprXsaphe+S
	U7JlmFgY2hGRbEp5HAmt8nyFZTDCzJeGOVQkPCo0/nWs8ARDjeMMjCmpReuoK80/OTwiALDWbTt
	pjEVWiLU1x6GHkzEZxhmX8WMOlhncM586u/1PIP9e7Rxsott+Gzt/wbg==
X-Received: by 2002:a05:6830:918:b0:829:8a9b:de79 with SMTP id 46e09a7af769-863f8911452mr1858017a34.4.1796380151213;
        Fri, 04 Dec 2026 02:29:11 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:10 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:49 -0700
Subject: [PATCH v10 04/11] serial: 8250: share the RX trigger conversion
 helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-4-1a9fb4f79635@gmail.com>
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

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 14 ++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 939b7d4209f1..8729619160ea 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 452851815ffc..73bc9e7ab703 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3015,16 +3015,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3032,6 +3031,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

