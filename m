Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894637;
	b=ceMgSA3tusba3tFhxsYYOyBjhezYAPCDc7/05HnZ1QQAT53o+Srgn5V3jx87raTzVbyy
	 mYIRpOzPGmLapHL3Bmm1WqCXTcJnGSm4q1fB2jy6htALylwhxd6QFmIdYdDnSB1ZK3DTj
	 WWYEbGZ7gXyzisPiOnTAQVMunEWyH1FY6giNdiGxSWqhqPr6pTlLedOs4tPXE0bz1GzYa
	 Us3j2Sv2WBmy7BoirPPzKrb9tzCEGr4h8xbrMsl0TIPfnZuT0fFMwneMJAsC7almhLzem
	 jzhMOuZ5kXYGVwPDaW/RG0hp9qoMCNVUnXI+cip7VP5O0325095Q++XtSCCoyTEj1uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
	b=gdo18ZtRUGUml5X6r20y9o/Ig1fQevzboZUrYYU9QfYQYZnUBxOVRWMCQTZsx3RONnzO
	 +f8/LmaiB8JSpnz4vHOu4ZoRA7TJbGceqU1ZO1q78v/LRZNvc7WYh5RFK0lwRM+CYXBe3
	 Ywv+FUnTYLKZ/91JJJAHVOHQS4YEsBwKs4sgkT+jAGzmX7PbWxIhMSxN42kq9volDNkvz
	 3g2fTKtJ9+2UB8IyxwM0pkbENQuM9VKHqAVJtnGotF4l7+Rdy/ITszrpEke1waIIiGwmM
	 c2bbr2mCujkipIIMjTh9uhzMnf1IO/KIUMN1fLWsT/I5GtyqLz99sbuPbEIBTbj9+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mL3b6N6h;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0AF4606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0AF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mL3b6N6h
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6d68de53053so1434252eaf.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 01:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894635; x=1797499435; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=mL3b6N6hC8YIOt3J3++0wN1VhoJSyx8/qP2BE5aKjb763qyybZbwIa5cQp4B9XUT06
         befvs8DrydViX5aUUO1q6+ZvtpFlUZjdmr6rnx/5r7Rt+G0wv+zlJZpGcUWg/5RdXxAK
         Eo6ttcDCNHFHPNV+5HXZHqcljD31PT1nP3G+FBeXcNeA2CUwJ/eDlJIrUIWU0pBsC3ex
         SQwD1a1Y42cEX3r2dkTjEtS1qoFUGiDCX3M9tCNUySTxBXf05pswMGUVW3LH1TLO2YGX
         jB/28ZJXpOQTELQai+puiYNCSD7sdoywrGyxD873S9GTExz9HZFGeAExiMhjR1VEvt++
         rRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894635; x=1797499435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkXP3ncomEy9IY9Kw5P+Npz+Tr+ZXUWHFuPV7mpWw0U=;
        b=C9MEecSnqohvhyVrjB2tT+sin93/7mxy5gN6yRR30pzobxxDENQ8vU0kVwJP8hCpn3
         zetkuOvMhWbzeJaTczK81Rr166SBC3DgO2uRoh/eCwnLe0InEua0bm45uyxXIg/Eq5DZ
         8nrCJ2Ym4hHXI+dW03TumYzp90P6HqWbCE8uMupDrmda6W+AkY1/Dj6AUPrUtAV2pAWA
         RSdDLxM3Tstqrlo5A5Y+6TO3QMkpKGwEECL8G6E8DBxHF+Xf0dA6x2QqPC98B9rBGQSR
         SelemJZPA3gt7x9YIa9zG+zlMlKpqO56QdlTVOtNnASmYegPEkdGB6ydg4SnJd3Ig4e1
         d2gg==
X-Forwarded-Encrypted: i=1; AL+hErE39gPr+OJDEZJL17It7sSCUnGgBPpBSsBTlO/SVsTURQczvU3Tn0RQoj2b5U7J2Z+kMf3RHZeCZKyMOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9YlAJqudirOFE20pTZkhLZprAyI7aZItMIzd3JBK5zxeYZxJQ+
	h3OyXbV7U2/00ACzvuNwzrEfcZxd2MQ/ZMwDwKvJtSZ5sfR6VPygkkIH
X-Gm-Gg: AZFdTZczD1Sma9qnOalxD4X3IiKaNK6zyUQ2lwUV/nlXOUMitntiP4QX4JFP6RDh2as
	MO5T0puieNKbgMBxsaf4q0x94DYucbMmhzeLECGSVMu0BFE4rcQJpAz+rx3DsqBrsebRrprsXXy
	V0jXSbxnWE5NY9QPi6YZb9aNqtolZjeQ10ZPIXxis12KJatH3f+zjHwLovQ5tpATXZHmvZCZyi6
	LC1grbpQom1LZlV1YVEFy61U8cnI1XNXmPvu57r9w+tIKxb1jnegLJ5AnCud+EswTTlFoXRDGhe
	gJAtua1thSu/tHzDRLSA82gjmgV/WfW8rSQMGSXMuEgCQSvH3jyuR/cpNyzHaWIZl+hef0jS1E6
	lDnrQuVeyg6/sTO2Glzw6uuWgVMwHaFzDVXLSYr4x6nvxEa5F+bGwuGeMN96XBtE7fccp/252of
	8Ul6D+DDvUPuu8T2p2xUamMadg3nk6ZIUYE/qrnQ5MRXPLCgVy0/U3Bi4Ag1TRtklqi17TMAhOO
	zxKCE+A7aLT1iITS0shCD6+CFfo5gwGxwWM+HZNpajhJBSnmQOX8dpxz8gHL+wBfhYykqhR9rZ0
	ZEysipDJ9cY/ZNPJ73XqWjJaDsabR9y1UnmevnhM4Yc6Z6gSEvnqS07NP/VeJB7b034Es/AEW1m
	Zrvd22qSyYNJWYnkCvi046sseanUnF5RcsLtxGLQPFY17rka6SRb8chPiiZ3cJmaAXR9VmhVWRS
	0oSim1KpgtfzM75kmOkcnt2Jeg+w7CrbE/I1Ok6T+5ulGhFEQHb0iEOEjG5HY7UBCuEzSoBAMgD
	fs=
X-Received: by 2002:a05:6820:5709:10b0:71b:d1db:4af6 with SMTP id 006d021491bc7-71c29cacf87mr2766038eaf.83.1796894635704;
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:04 -0700
Subject: [PATCH v11 05/11] serial: 8250: expose RX trigger controls for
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-5-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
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
index cb882a388e02..15fd4647bb6f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3121,7 +3121,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

