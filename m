Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733564;
	b=zdvfqGx1frULyN35lOzBR0oLj6lTdyIFMAEj4Bpv88SZ5xvGCEuZ3RZW78334xwK9OBa
	 CMBUEChQSbTjWyUG+IJTjlC+jeC4XXvf5eRDNJoXbV67QUa+fhZj4EE7zwEbHisS955JW
	 F+Cs/zJvic16Jeer4ZVmKtLheAM1Cm4ZrMwynEBVoxKMrercgvW7/YBpA9fz9JEyTz5RW
	 7ehaRFiKwOH2RVEVAmvbr6/RdWXiJAW0EPD5S2i13Eh/6/Eul9xzHYBJcaXt+ZT9YrKTl
	 cRZDg2zwBP98Ki8igAsqTJUE2o7zTzRBaDmVSaVBGQ2UUkt3H7pRg/DgXo7mfsGDcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=16heGHpxMvAbNYMwRfPN4URoKtac1QRnGkDPlrlmh8/uGnmJtvyfYpS2vVOEdekVjiXY
	 dj0Xv4KtXYpjIpnzF4pTlg1+hw9vzRSWXcbMPukIw2yaci+A1rrdkQTzxi1VVpLcbYQ/o
	 r1isTuCcdF56ntsibm3O1YHxtCCqNVL4LOlyicDnNzrtmJGCth/KzOC24uFQlhjz+tPFq
	 6lNFBL7ywtziBxQ8+SHHeljpJwOiHW/P8yiAANqiPdAkSKh+wd5P2BG2lujyMmnx0YOFv
	 4Kw9dwSPgrWl2P+TwsOStqkaOiFEprwAK02du8To20i9MknV6vYhkOFs3DRs5vGTmkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nXe/IJBs";
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7701606A31F
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7701606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXe/IJBs
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86882c3d721so1638937a34.0
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 08:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733563; x=1799338363; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=nXe/IJBs9O7wMlAfOp/w01h0iMf6ZYmRBL5VHfv76Ws31GMiZtBR2r743SaWdVjCHI
         lKAv9P1HnKeWRdixU6qi4UYooI/K4eXVwT0VKDow5widSOAtb1znbjfY+EMc8ojMCVFq
         gp+xjY8OuQ90rjTj40+0gVL8lqefYAK4IVpuNE7G1OSSDYOt5sMlg97GuSdgDg1vH3i2
         mcm6o+MbZNYLUNOthnVVfVZUs95Otz2Kn5FumGYRoE8/t1sJ5JiiQCMf86pRjAvtO50F
         +8MOIfcoa6PCizSInNetDnUmLoTWH9c5wy7tIMkQEXwbiBYjA+OmF1kojyGpCcSa15xe
         N08Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733563; x=1799338363;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=Z9ruBSIEf2NYHf+xigJ1O+60v1oDkom0LFoeXU4S7SmGtVMrAM/k0798M/2aiujS1Y
         Fsk7g1g5f7+NzQ0zDCWQTn+JFl+/X8A+xIPuExLXCMOnkrslcdyh6/h24Msy0+ZfrjSi
         4YE325scbEQz9M5WoPU4b+kDKR6se5zzTC1Hc5Xbj859KU0Auz3iXMh1AdioHXghQp2K
         G2roSdKXR920FXzWG5igE6DGWXlSeuh3iRNKJOexgp8jlvrY5df6TRq9imwtkv1aiz2f
         AnUdsfdBBivOOBbAKed/egaPOYaFrBPvACHLxKhsI+X/48C3qrbw2Bou+kSQbTj09ghX
         zWxA==
X-Forwarded-Encrypted: i=1; AL+hErGMYgh4HWY5NLQ9fKuYmVI8MdhheLROvwO7Tl4Hug+Czmt0rgsuhwX7g7vnIJxdxI4a7KpdFGvVb0t3dw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEQjkOKBfoIlNnhX2Df2aAjW81Vydoeh0ZnZ9ZJ1Jeupb5OU5Mx
	XvlleoModSSX+ke6mAglNHfL9EPlhASkYM47iGsmqn27i883LaTT7q+D
X-Gm-Gg: AZFdTZehjOql0mUA0E6JWf+EHeTKbOl1jA48l5V0tdQeXVIes/oYJDxhVrlsN5r9/uO
	t3/kq50TOoFoMAWLoTgHKmrsAuujpHfE5f2dpvKxxDXFgKlSqU2sVIvlr0tXfeQfye/tLdxOnc+
	ANmRfKPm80VlVql3BHEDbzI3NtLRQP5xNd0wLT+1b/lXSvqHVE+oUYOI81iGs5nyPQb1u98w3LV
	Ui7EKGkr5PSWeoZ/aOG5PevNWmbL7YBzV2YqPrM5lPrgmTqZ09dRenCntiKEGXt99jbysOhXewA
	cxEza7hpQCkBwKdDA+jRLjL+zY4XJTTK9jNlnxesSXIPiGemf96vupiyZ04OcmceBk2bUbkTovE
	guzPBPHqNnp7DRNTTBAebFTAgQKrCHGottgktZcDXf2xHceizzC49RYIv17KySwP+fhlQVMjt00
	a65BYUF16xcl0fBvIMHMwGkOitHuXRCL+ja75uLjP+WCxPMpSQwtv3aN2cQlYD3DFCr/m73gGxK
	+e22VNV/r4nKffAVPbcsprLDSaCeMT6oedDod1FOZT08y4rbpRcePEWdFC6UMAZStjoh2v5Vcv5
	pXRb3Kix3+ptPlSyCbrkfKLCJtEaDGTlr/PZut05b2YcFLQIr0xRXLCKiB7UywlRyIEcrpMuTfv
	a8ko/bMRPAMGSVTC8fh9fM37bwKphsXZXrlaJ4Pq6ztKbUSi2UB9HVyDUcDlhaxexoyH9P8WAN9
	6kz4/aJPw+U1gdrD9/MRc6MFtDpU6gv9TDxpRW8B+ohvzt3JQKnw7tdb0fIyZL0ImbqxVW3kcYO
	M2TeoEFhGf8R2PtuzOo3WL4fWk=
X-Received: by 2002:a05:6830:2706:b0:862:c089:d895 with SMTP id 46e09a7af769-86683d73d24mr26787951a34.0.1798733562890;
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:33 -0700
Subject: [PATCH v7 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-4-3f2a538ef0fa@gmail.com>
References: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
In-Reply-To: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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

