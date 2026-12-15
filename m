Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375356;
	b=EuhWNBrn3H7s5dZ2XLe/4H7Y2lYFmsFGri4MfrmPgKCiD5WI5N3Go7Ph/VoYYPkajrys
	 rcem8lrQIotgajmTmiBKbjQVm2Y/jyQbEvYACqHzrjjgmRRMNEvv4u22sLTg7p7oD/JFT
	 eBfr/sjYV8xZkRDrBM3TGGDBzTZ8p/3ExSm+4b6e4sSWuO1eFiVrMi/JLwrYg0IDRP0Av
	 IWgYm+ATiwlQBxiXzJTtmIZybpR9YV2jBRi3O6lcRhPhEMC7Y0qSuHqWAaMlB678KBAF9
	 HHHD3Jxq0aTyJQMuQiewJtiN/d3LaD0dX0OjKGbsJyoaXY+g3LVxJGNF8PU5c94uBqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=IhCLYkyE0BJ5UncdwwCVKhG7qccZaO2zfEFnW4y9ixC74fwUIPpNn6d193cP58AE1Rnr
	 46D3pi617ky6co6HVNMrAjuzHdkYhIxSnLXkcaKXDlwOdRMcfNvLQmPldYq/UnYaYqN+W
	 HEfRo2j+NgysDEPu2HRYuDtIn8aynygHv6QaeKZt6++QRd4UMvaSulRENsZWgtrjvmrGV
	 AGCJDaDsGXXEDjLEYmZ99J17DKwsDEg3Hgb0b40kJbXSJhLQ4v3sQo3ju7rbymTIBgrx7
	 EQx0QpsXPGLpiuAToTT5MGP47xmbqPFGJ0heink4GLwU6IvQUpAxMhnqph3SoOWpkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJokIwU4;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F7D606A696
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F7D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJokIwU4
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4ab8cb2a6e4so860846b6e.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375355; x=1797980155; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=kJokIwU4F5CMUl3xYVwv1sIJ5mJK34oXjjy2OcH0/b7jMnL6i07gollug0jvhkKPiI
         fbqxd6cs/jibYZ+YlfnJX1y5Zdx484whyeActPuOT8MVJk3CIjTV9LkUwpS9cnY666Ky
         7kIoGKnNvamhmr0Xdrw4YDj/5plxwLs2MoWyEzGs5QrGj7zUbe8sHkt+9/BeUwHai6GG
         rNCGr/+KYRIfB4KFfhrUq/12WUbofs3w8nJEIPwmmsQppTq3tApHGstPD7FmwfzC+2hl
         TZwOSS9zX/M4AGXj/97q+9LWN1cyCNWNM2a4uJNMd9DIIu/0kT0Fl+Bi7NnbXME3VqSa
         NKIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375355; x=1797980155;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=YRl6rwsFQfnm+ZxJLPh53ZaBdAkVps5Yg2/BW/BRGI1OsqG25xJgSHfeDVZeXrCy62
         L97e/OoUnsRQ5Y0vLD4us8oChtOm8pLY00M4a9aXn+2Zq8FHTZhlTlqROqWIEl+iMEWN
         jyMuABAgar6CeTp+24UVSCEZaIMZ5P7guVvI8UxN3Aa/M4eM4S5rUlN/Zw9uM5ko4L5y
         valMSAXYI0YX8cYh3R4OzSZltZYEuMhc09pMAOCxp7C2J9oBQ+LZ6/Bwxga2A6K5N5oL
         JC28451T8x7kru2jHQyz4RuqHtligTDqlnwHmkQh2m0fZMsHeTy8Z8R3Dv2gp+wXftdH
         tMJA==
X-Forwarded-Encrypted: i=1; AL+hErGGuOg6F6Y/JtNuy3X/Mgq13R94f98ueJ+f8bIIPrUXyExcx/2qKv7EG7M+9ezzu+zQN9G6WAcxvPnsuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEviHSRlzFm/yFgBUs0py7eGSL06PZ7fX/OoaRl+TpaUkD8hVUq
	DBWnZNd9wBXGiT6m43JXxWJGt8P63xcsjZi6nzRjZaHR/LVCVxTT50b9
X-Gm-Gg: AZFdTZculZh4TVFK3PESfGfEgZPXy17cpXmhH44mk00HgI0iiqgFOSBx/Y+JdY+qMb4
	fbPqzgZkjps58hAyhTJUk5UBE5WLy5bJ/N7Jhhhlvy91cWg1IjA5awEDXjtt2PgCEQHOtR2X87i
	ghAQqQQxZ3PtaagcGd1XWIEVUjLiTIdDe1vAP+MvWQO+EDSPDwbDA+aburmqWJ6S52dEneJ2u8W
	wmBfY5S7Lnkp/vfrxQPPyJQd3t3tPKYHotkJG/rOmR9TbVYNn02YJg8rHesO9Qg+0qAAJ+auBtC
	y5k/S3UNjbe5ZlsNO5NuTHD2JUHkFEeRebMhivTKQNCaPgDmnZLDl0PgpUej7y605BIdf7jFHvR
	XzG1cEwibxNXPst427Pfg6tvnbgroqi4cRkXGcMqiSGS8gA0l0UVlzlHtCAbQdRA91aI1lFNHiL
	tVbtlYX16NnkZLBUHRcEuOdx9ksyYbznAcju0fF+MGlQZdJt9xs0l01PRsD4hldA4DRPWh8fsSW
	9ptnGtmwzu23H3u67MEh6nf4f/Pz4aZvvTC2l4cmLoolX1uR8nu+XC58CRMby0l8S1YOCq9xoso
	NwLPG2KLG5Ban4ncltOfSUOhiKV3akT+EWYnWxSF56z12rgJGCfIf6dFQ/vjJHxdD4a8EebWbE/
	4ryhmhsE7OpFstRy18+jml7mfZ2RxDBCM0mic7cYY4Ly/gJBWS2ikh0JUXBnVzVBHTkksNXLJoH
	zACwbvE6YH01jbPprvsuUnjk1Qw1Er5iL9gaGSitRXRIz8M7SG302l3v6CJgQP0WWFQjm6VmDP4
	ctG2Q==
X-Received: by 2002:a05:6808:1984:b0:571:dd6a:378f with SMTP id 5614622812f47-581f22887eemr1110881b6e.62.1797375354643;
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:43 -0700
Subject: [PATCH v4 4/8] dmaengine: sun4i: cache cyclic residue outside the
 channel lock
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-4-e71a5e5a8994@gmail.com>
References: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
In-Reply-To: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

When an audio client queries the position of a cyclic transfer,
tx_status() walks the remaining promises under the virtual channel
lock. The end-transfer interrupt handler needs the same lock to
program the next transfer, so a longer list can delay the restart.
The next patch extends this locking to half-transfer interrupts.

Cache the number of bytes from the start of each promise to the end
of the buffer when preparing the cyclic descriptor. In tx_status(),
use the first remaining promise's cached count, substituting the
hardware byte count for its full length only if it is active. This
avoids the list walk and accounts for a short final promise.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 30 ++++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 94f17ad15ba6..390d9943434c 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -206,6 +206,8 @@ struct sun4i_dma_promise {
 	dma_addr_t			src;
 	dma_addr_t			dst;
 	size_t				len;
+	/* Bytes from the start of this promise to the end of the buffer. */
+	size_t				cyclic_residue;
 	struct list_head		list;
 };
 
@@ -860,6 +862,7 @@ sun4i_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf, size_t len,
 			return NULL;
 		}
 		promise->cfg |= endpoints;
+		promise->cyclic_residue = len - offset;
 
 		/* Then add it to the contract */
 		list_add_tail(&promise->list, &contract->demands);
@@ -1049,7 +1052,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
 	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
-	struct sun4i_dma_promise *promise;
+	struct sun4i_dma_promise *first, *promise;
 	struct virt_dma_desc *vd;
 	unsigned long flags;
 	enum dma_status ret;
@@ -1065,19 +1068,22 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 		goto exit;
 	contract = to_sun4i_dma_contract(vd);
 
-	list_for_each_entry(promise, &contract->demands, list)
-		bytes += promise->len;
+	first = list_first_entry_or_null(&contract->demands,
+					 struct sun4i_dma_promise, list);
+	if (!first)
+		goto exit;
 
-	/*
-	 * The hardware is configured to return the remaining byte
-	 * quantity. If possible, replace the first listed element's
-	 * full size with the actual remaining amount
-	 */
-	promise = list_first_entry_or_null(&contract->demands,
-					   struct sun4i_dma_promise, list);
+	if (contract->is_cyclic) {
+		bytes = first->cyclic_residue;
+	} else {
+		list_for_each_entry(promise, &contract->demands, list)
+			bytes += promise->len;
+	}
+
+	/* The hardware byte count belongs only to the active promise. */
 	pchan = vchan->pchan;
-	if (promise && pchan && promise == vchan->processing) {
-		bytes -= promise->len;
+	if (pchan && first == vchan->processing) {
+		bytes -= first->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);
 		else

-- 
2.53.0

