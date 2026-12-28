Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491692;
	b=NPmP8guBZaRPJmW2+lOPNHanS/KNbQJv3HhwjcyKkJhJbdUOcerAp6ST2w0K/C7D6pUH
	 fDMVOfHuwIp1hHAhLi1zAhsgce9iuO+idTpyPE9dxExrEdA+CCmdSzRT0XJJ5ZOCdu1Ko
	 Tm7xjyFYKwmBx+gdYmIyV1n/QvbAS4L0scVoOmBRl44nkMwq/UIkMQ033D3/PO++YtNGP
	 3xEn4jEDfHyuA5aVRgjNYvwpoHISrrMgL+hVv2Vo1o5xlnokkeMYrhSTdZUb0Fi4SA9uu
	 8dQd8w3VtxU6CwVUgRP6d/+6cymOB1Uk2sZ6wCVlt67scFvtW763Vsm+bC/83ooGH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
	b=yOYGmPpf/rdHFuz3wENlOlnJ8FL5meHsIaC0Po0IJioR+D7a8l6CMMh+Zpt1Sh63h7dn
	 X2QKK9xkfDVr0xlWgS+W1oxEMS/rDqCjeG8GYEkzE6z7DrOUFV6RN22UKA1ekyPelw4Hs
	 qNx4yftAkc6H0oBfFtYxLicFjXDOzb/90XV/vx05oLNrd4SldREaovYejWvajIftHsGwL
	 rY1WOWv6xB2yPiullXQwKAdA9ll0klHQZsa6ANRw2iu7FH1AzG7e6eyOl/ItBaSgzZYq9
	 UurHAuMnFX66FA2CifZxCtlJ60D63Lcp3NEPqX9+WK/NLZr1DS/via1o7pCCNZOFZYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BgB/LGtz";
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E99E606A68E
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E99E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgB/LGtz
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-720bbdbdbfbso2986067eaf.3
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491690; x=1799096490; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=BgB/LGtzKEyZI1vzrxul8S7rEe3FMkdFyAV4Mn7kAz0AYVhwV3e2+PjG5x8TlPHbRQ
         DAwBJRhOuCoYlF78eas31Q3VOuHje8l6Ou3nDjxiVIG8BwRLiHHUSW6aX7F9DwXjX3Ym
         SgsjQJ1GPgmE/iALyQxOD3x48rz9o1kn9GK3x+/GYiBbtVmcENoi6ZFdJlpiPbMybp+X
         Qq2DYiM6Wl3wnDRPX2q1s1iSPePOjYGnlYpuG3AEctSYZd0zIhNmqdye8SrDNgAz/Y1B
         qLxh5NGpId5ZZAF6IsbHtn/acJeCSqR9i3s2VHMVnZ1SVRbLaUQlf4jwCiHUwWvACQ5D
         DgxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491690; x=1799096490;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2pE9y9GOQit0Qr3Y+Frt7U0iZDN6RP9OQ2f8eP/McOg=;
        b=D6XBENpcwugrjYunIvwfdkN+sjYWs/ZFuoFAwum7dr4QW0lxYmVs1eeC7eo/c5fjSt
         dzykPcFLLmn73zLOgKEYmYXDUD/25IoUbx94n8g7qio6duHvphh7dBoS/M6biCAkysGv
         UWXA1/MbR17ASAwA/z/dEVXPM+x+JukTTdydZtcUEB2pC+Q48Q2CJJiGOg6kKaRLC8Yt
         aNSUDEdwUUyh15AGTPhcG7/ltbyTntBSzZEtse0MF9cQXCmESaQt7i2gaTQtOAjAauID
         5zgi7hjkl5Uq6Z+Fha0BIQf8k9ZgotGin6tXwVW9RBU3Bbs6L4HermgYqNNnRvPoOzxT
         96LQ==
X-Forwarded-Encrypted: i=1; AL+hErH5YmUzv+gn/pSlR4cq/wbfhdo7a74Pz1FI3SY3FNdfTi6W4B8cagi8aEhN5Ze59uek+MtrED6VYr2zeA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHUv4hwv4YIKYFIdthHN00sNSVQWHtVHUKGaBLYPisE2FZ2ZBSL
	I/3TrQZercghE1mD4xRURVjVGgxDGeP2yBLlrOMI4g3AgmGzW29IhGrH
X-Gm-Gg: AZFdTZfZkGlwyA+b80jOJ8XCXdp9IRHvL1PY4T+az+juEan0mfwU/6DAQVFH0gdNU6B
	hBUV57W+IooPOKIVqBHDhHrFDD6/ATueKjhL2j5eFUk0EB+hGczcqzs1WUzVVqSA20l72XnFgLA
	JSAXxbFko19w5DvlEbIL5YqSJDkDp6l+gMWsHu5nAo7PjtIZIZfOWtNldXI3Crjv6VLupmWUPJU
	LFoJ/uskcmI4VSIpR3zfX431dPK86vYPnh+SHi148YjhY+VkwV3GIm0KbjwI8HjCkU5Ai/h5mUl
	XxvCePQIO1H9uXbyU760Qzg55kXBY+WGqX9+0RPOCOEq2uoI5+gvP0UWWiveIWFUBDvQsbKSVh4
	Degsv2cQdkVb+LCQWwkxZNaOBGXkT1WoCKPNTAj+/9emK6I+JTIRMCo8PWHbcgkTPNlYprEDxwg
	6o3vxspMAuqHA+I1ea6ch+tuHRA6wjAoE/JCBD21WsVUcSsv3mPMLYzIypojPiA6TmwBbQqmg69
	8cwJ0IH3On38T6xJoU4FZG4CVDY5g6FF+rcoGrXmE3WD/N19irJ/AcUxHoHiKTRaBDaD8YqR5z2
	LEdFVYCCRWctd63O3aFWEith4FOa4zsrL3NjG9NRNAhM4RSjSaTZGlTOCtBtBzsnp2T06s1/fMu
	FYe9XaBiEt4I0I3pSP2snvA9AtCacrIqJ8GFhCOvV1XtfOFM/BlcIWcyir7dROv8j+g1LqnE/Ds
	FELsmcXoJHwv9ZiRJ5QtEX1U7rilt15ZD0FWKU9OboCt4c0EZspoW6ACCjQol/WtaOOOJQjw41Q
	+RZ
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id 006d021491bc7-73ac7e903dcmr15722003eaf.74.1798491690157;
        Mon, 28 Dec 2026 13:01:30 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:01:00 -0700
Subject: [PATCH v6 4/8] dmaengine: sun4i: cache cyclic residue outside the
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-4-1d58e487b30a@gmail.com>
References: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
In-Reply-To: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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

