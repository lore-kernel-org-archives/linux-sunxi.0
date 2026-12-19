Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665002;
	b=2qCQ6gXOnf1WfkiCM9YyP6cu+ydBHn+0bXYuCqAwYHn/4QmciWbk33K3lwucngYx0gxB
	 jN70PAG2SWEIWplLTtM/77TqvA/2QfUGMv20Y7TSyZNOb7EBM57b1j35D0EGtJAGl2CQg
	 fA63JCQjSwvjzI7udmpTSTlUtYGNn5xebil9DX0SrDqq7pcxY7E0UrVZyR1qH1vJ5T4D0
	 20Ie0V0bYV6N4XMQk4PQAe7LTF+y4z6KkHxfAfiM+O+gJPFkweM4kx2rFbyFKEjU4zkB9
	 gu2VYwIDFwPyUjquroIwSog+ZwnS5Q2YIiKVROs8i9KGdhVlYHs/+N8SqYbXAvzigfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=Pk0fkdvOaZy2bYiYSFtnTUEsWgi6/3Q4qG8R2FmaIQy/23OTCutohFXln9aSMAWOnyZ/
	 XpmMuXZJsyQKcpalaVXT4UYOhpdcm/dejBW+SPzr+txAj2Umt4YfhTfb+pwDxflYFnyLq
	 n4Vc/koyHhwhLGqAF3RtqKfRqAwOkTt0z82jyq7hi3W1OcY3vEaTulQhcObgJBHHqqRYc
	 LbPLCPjLIihXL0GWlYJBtOS5qLfY8BQO0KaRR4wKbJLHE8MTVWyPNAwqN2bzUzOdobAjD
	 hRs/PAU9kPtQve6LowsPzS/o1hQGFieM/TJn/LRgSQnwPU9YzryDyxtwkzaWQXyHFMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwzORHKR;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86683606A683
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86683606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TwzORHKR
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-843cf077f10so2522465a34.1
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665001; x=1798269801; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=TwzORHKR6TW5w3avu0b/W/pummLH6gTOoWEPVAuq+b+khMNz2fTH0GCtnhN+EZx84a
         hgHAUdahZkgBbq/QP2Fi6dhPKW8wJDm5uQxcvn5yaHDkQWBRbfPUG6ZbsZGylpwS3uq4
         D9hjiC2hxnwIRJSucKpy7FaeRlBMJPyy+dnsUNdG3ZC1CLQkdrMrU9pnTUoYbGRWIkQk
         3JAnu6ZDcn17PvCLBDf7pihtd1+tHxdUnmwoH+TA8Y9AD2G+0mrsCiW5UzEnlOHTtoDb
         dYTXY8j9yoJrXMIjRhC5y7XIuEZ7f/8W1qCamnf20NiVgArZiGh4fC7C5kxmSt48xlrz
         Qnkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665001; x=1798269801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=HIdSEgo8BcSabfK+CoSw7RuQX6Q1rYT7ynoLOzMVqyc022nthX67iIViGZufyHzIFN
         FycsLDmEK05xSlBe+3mIyWDpeD2Btq/Cavcq0IcRb61y36qp+57cJxXMUSPNd/EK8X14
         RDYZjM3jgJoedsqiRmj5Z0Mz+r2XAtlpwEEhSsXvrFgMlxYtFLo0PCp9nsUBfHHd+ABZ
         Nbdp7a3ucfqe/b44u8XgSZ6L4/Ok0ZUr/m7+gRMNA0UneoFWBJPUWrcYnJ4hL7syJqqv
         fWGtkPP5pviuE0mMVc53h3tek8MjKAshug8pNSNHTiVPixHxkKRbNBnqx0Ge3nvCzDkh
         a7Bw==
X-Forwarded-Encrypted: i=1; AL+hErFx1l84ABvJoIVX5TE4+T+jQaayq3mnDcAauGJWz0noTqr9xlQI3X1u8wfRAwNDUGtC05bG3aV/QwsWsg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHhOxVXMulHK0V6yJUqRsf3CItgrNAWN18EIb8lFKcNVFP619EL
	Y8BR7LQgJw8kKD0h05eh9QPsuqrKRaTtxHfPE3xIpGub3KozesV3sxyT
X-Gm-Gg: AZFdTZe3NnXPqNk0bL/Xs328jdGTMlww2LRH5yjc5x5RdCKEPS3+wC31JGjuwb35uTr
	AOietIAs3i9w861GEnofC4AM8A08WHCP2NTXqCkFO1t8TrTyuW5A2ayyW5d7XowqNQU3Chw5IOT
	TB3KasLjUH7I+Tbg321hR0gq6B59UU6TnyGS7Ztm9Pc0j3mj9MIfONjBbPwSnPPtdw/8F6OXhsP
	Wli4spfcWbEG5CCOLpPdhg1AlCWhPtIImbQ+Mf+bOreOo32OuL8qKzm2klH1aQwQCGHhCBwXvHY
	0jUSomrveZrMlo8FjBFPKlr5ReUmjsFvjwzwT5RT5Ybfgv4UpZziMalhQZ1ZImVvxI8okUwVJUS
	P3XXV1fPKCReCgD2cnCO8hCfm02cSNYMMqJBqUHIYtwuxkBbBZLlflWHGygwSYH20GlM1UZjFTS
	vYH4xLKR53QWVFObqve7LOxFYh3uTfBphpGL4i4R+2IqaMwOuWVea7QmFR6TWImoKszEqE+XvQk
	LSkb5KLs3IkU015PdVjF8rzEgMGUMsIFSPwjBa7bxxZchmfNmEl+2surwZy2qhveqRyFR09mev4
	H2EKSE5WlKk98t5W+ZJDnXz4l9zMTBFlq9o0OVYrHpdIgLbNJQR0Cnua9nVXk1o83eNjWouZxbI
	jUxW4dC99/oAVxXEEFoTwTaludlWMm4Apt4fpqkAw7mZTE4duW/1+ioISRwN9w1+O0ypOF/IU17
	uwE3y8J7p2BJpTPdjQODKEVy64COue24Fw+jRy4En3j4DlTNQhZn6kbdIqhtT6VSXK8R+2NQ4Ps
	Ro=
X-Received: by 2002:a05:6830:43a6:b0:864:acf6:4aa9 with SMTP id 46e09a7af769-8664e5c0030mr367913a34.5.1797665001597;
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:09 -0700
Subject: [PATCH v5 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-4-7f67d9962409@gmail.com>
References: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
In-Reply-To: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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

