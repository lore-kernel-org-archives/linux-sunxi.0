Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913828;
	b=bT6k1NUTMWOchqrn+FZw6lPKZ0b/DHCJLKa+NLIg7Q/eniA+xJLRkRSwRGP3oEk0hqOb
	 akyj9+DHPuJwwCSHRQx0aw8eQ2jiZgsDNQtJCtDMp+ZX+yaPzd2bSuePW8wKDTXozeLgn
	 djNrKRkU5HJmxZgthem9LHjHrBjZxgd3owGCxZhmzknR/ohHg96W9Z5W20oFbjsvVeAmn
	 23cD4SDEr6UnAlREWQwO9ROqeSIk0BFHwZX1SeBr8vkdk05qf8iyncFYlukdkEwGWo95E
	 O7jbKbJkW0u1CnsMINePOYhBkauP10FmBPfs9c3J5cz5FtP8DY36OL5pISevJOoazHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=GCDF0iJK+2pvPAzjpxPRInK5OFrQ3zDsL/COVFso8LkzWshsGXyYD6DlbxmAuyzjzogD
	 fjRBHFfn0Gia97OR3zmFNl6jnjjbDwvk5oQsEVWIja+Q4fdtgd1P596YbxkxRYeehs38V
	 AQcJ4BPZeWPrIFslLap/M7WZWk9pdInwk1VKlHjskMUww9gmwxev1dGw0xhzeoj5ymm4i
	 OYdZ8iOdMJGKO0cEjNyBDVkaEuLLjPKTKs1SDEZdz4C0Qntr3Fp5H80cfaXiB2TbTwwbu
	 buBWXh18/24GMLJPONbf+uB4pKSO+oz/+HzuwqbY26EjDN9tBxR/2QBeI0OAjrc2Bsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDTBJ3Pj;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D012606A68D
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D012606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDTBJ3Pj
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-52c797a57bcso3490522fac.1
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913827; x=1799518627; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=bDTBJ3PjTyj2hDuhyvxOxi4CavoESAdiPOjboT3IPOgu8ZO+DHZXP4GIHgmnKWOeBW
         LkOueaaMZBcLuAdybxVRET9jXidN7q5c7KmGRGwlDfs5tLxd/MERUcvNG3YAXh+i06Wd
         oF/8kIIkpQu0s/uMoikaRwkW9hjdFP2//1H3rPj8BYA7p8Ho13jeSzTvxTS1UdokdRes
         17yA7L175aW9aDEVIjfuDa8krnwqOXrElvaOWlRs+4XjLliX0dbWZlpvuz8tNNFAhUCx
         Y23pflYlZ1GG4CIhVqhi05GvEET5NxhmuOWLAVt+rk3Uuzqey56rvEsocCGtKLIDzDf8
         gwcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913827; x=1799518627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=PfE0WnSvBdgZkRdMUHBwHXFebdL1OQdz/KCR5CsRD74TVhC48F7fb3O63l/CQNTlIB
         wpK2ZKLcyez9sALBKths45S0NwT/Kbiz1TSjWyMkGLR7706CUC1YRICKmz27Dkhm+w8Y
         H/xcZkX/0hmLkGFNG6idAlonFlYD2Him3pBcUIHYGiEQY3x+D0bGGf1I6CcWilQTvw6B
         VvdygNr+7eBTH1KMStBBo/NfnMEreUHgNxsmaWCin+vxx21lIvVa9u5/Ir9ZO0U57dC0
         uMvlQWwxRCSnrU3ptkU7FVAIKwB7oghjsJ5B6K4Zj7I1ZH3utI08gTPYJlDTpL9ytEGC
         vyIg==
X-Forwarded-Encrypted: i=1; AL+hErFyOKpEtEnOlSy0qCXQM2ulPxTbAasZu0bXu9BBiJKS3Pdli0I/0dTt+qnRM8UhvBetynw+AM4lZBkjyQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFY99yCxKlaDMmyFmGrGj1cW4n/aq17OGZX+lh28kOEjUWQoH3Z
	wE2cAfwSDmHhBShwLZ3xf1ItLrISCoVePEl5NHkGTBK9v3sEE2jO3br7
X-Gm-Gg: AZFdTZcF+RcV9sK9MdoAq3miK/VDPZyrH4hcT4qVg/QwiR3ofiMS9d3vR+tBxn6abpX
	iLvvsVsKWzPsHTp4T85zu9GIp+0dm64sNRcdNp2clI7TjSPw/0F9m1nNCsOewbBLDASfgL+XGKM
	Jse8I3F5HnesTFdLudSYUAERAOKX4Ea8/mLoOKUSCrZ4ON+syKvZ8s/uEUm5Iulk+gD1vfiQRSB
	fc2VBQ7T0E+5VMQ4a7vofa4aw0+El9qWN+UonM6jk/HEKF0Rq1nJtLKgdIOhOWkZ5jUD3CoEXQZ
	hHtYYP1antusYmzmChGdRHuHVwQNPaQbYDUqRJW7PpHdw3lziscpK3SlfHQn4+okGjIOlsNhGiX
	Qq2rsYrjjVIGPzDSolYvtZNOmQjH3H3Rkx611p4dZenmVDxP1OKkLIgUw+nP6nxRnexVzcFOQNn
	1VShwR8aP8IA2oe5yadkpl0/Ahac4toi7bz9y0U4O+pOWRKgwkCei3XzbzU70PN0XL68lth2SzC
	pqNAG8VMkHXvNF2gW/4ASujyLo5rimsPxLtDpyEmNGOEWYJEr5Pxawv6xT6JNg4TUaS10136o1A
	ibRSbaGLjY0ofPhFNCtumUTIGZupFyOkw6pXc8uGej+ProMYokHfU/wCUmhhyWeTlljWZEYbxqY
	SVddMC/3QElTFeB/PlWIj/vxAUuH7qfaVGyWjKqc+WW5LbW8uX1V4RErQcQm2z45I0PylKdQz95
	uFrONQj3hurUnsbwNgY1qdwZZFqNiA7anfmuEreJVkOSYZaeWOHWVjc/JJEYneRXuqXoOfbh7iX
	SHzwTj3YeI7gp34itB9zVwv
X-Received: by 2002:a05:6870:21e6:b0:491:2ed8:3505 with SMTP id 586e51a60fabf-51a6ce532bamr30224782fac.0.1798913827056;
        Sat, 02 Jan 2027 10:17:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:48 -0700
Subject: [PATCH v8 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-4-cb3b152491ad@gmail.com>
References: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
In-Reply-To: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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

