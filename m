Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375354;
	b=YOIoMAhSLLLkXAaTpEjNkwjjN/gbNX45w/TKaVclbuZI7Rnm0UtpqmoRt9ukw9VTkjol
	 6aA5G4DEBBfLbbiTzQb96GeFoKQWZoiqkGwnrrnhTdZrfCr14qgAZ+FfPAD/OzOwcATJ1
	 ObKmZF4cq5twyAKG/liYGS7ClhR5o522dTjJbDbk8tIClXOl7Db4Ic4dtmOjgf8kifMCe
	 cSRzv48mgG/gLAc4F0HGzg0ubkp2geePYfcobcwFMHpXG5xP0zZsORxve/p5Y+HWJ6BXU
	 5/3XCcqFD2KhzbGFDkDhMDW5NvUN3iIdn4KNgcpk01Y8d5OT5lkIUCF6m+7QH9apB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
	b=QEgzUcJaLuX7ZqXFKw5LPNaNoCkxdMUNdfZ/Xd35p64iMQ0RYn7wk9BcmmClQhasOX7z
	 Hx7kpGPpqqF1ynC4z8lvZp7Q/xj430MOXR+cAu1vfE0l09vhbdsRCRGouxxlK5oPpQ0zI
	 oO8jt3cujq3i9na5jFftB0/5+jJQ9RRNVBfgEoU3JD0K7QcgdlIElOVqF5dYI+eCIPElJ
	 pFXV5drIfhMJGx5oGRG1UlkD3WNci2t5n4P6znFnOYmFdESwVFzfAUNRQk74L/dfBhKyO
	 HmaUamYdJoqQSXT7WTjs0njde4B2KpN0J+umPzz9Zyyh4G3BlJU/SZf81yI1E9oUBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA7MARlV;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52268606A689
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52268606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA7MARlV
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-57297329b3eso790868b6e.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375353; x=1797980153; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=AA7MARlVMrP7d4QWGqeMmaap76P8X0W2m92TQH5qpJTvdhBeWuK4hO/eqqXY2gauFe
         frYml9o21eGnu/2l/x3CBrFhDY9+Y090wigIsjTk1Y79WSYzW7VXYGvrfmj3Ysjpb59A
         NXxhY+qI9B7/yoWRZNEG8GJZEAhL/wm/8Mh9a91NlSvzFITq58NjnmX5P3wcydG7DYyW
         sxwuTuuwMemJRytjEGt3ft3ZjVjRxE/fMeacM257po57r4dSZ7g7YTHnZsed+scWKapG
         uySOhKPG1tBRv+Aq9yUkGd9m+9DRya9l4KOngI60dP1E6oQaXC3lq69oDJHPcQHWwt5o
         3k4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375353; x=1797980153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mW1LZ2L/2D7pBmoyJTekhmeKvz0QAzC6iLf7kElu9A=;
        b=S/YOal5U0mb05Ly1a8KRw1KW8jU1VCaci4BOPAB1iCMnkfWkX8DT3TPMhjxLDsQBRi
         HbyQ23Fsa/ITjs8GOaUO6XHHjVhyWHK9gZPyYJViYTPuUFUDqW2Vql2xpLauV90PBgxD
         LhSn/swKNDMI1u2uzp3tG4lE0PjorvvsXheIVjpEGaso2C2j5+OwSUQcs/7M7c1z4LTQ
         N7w4w9z2lcvprTsasLr7Tc26ZJyvoI84RGt/AMGfvU4ShlJAQwpGMuXrBvlNOuMWtwCv
         C7oBNDo78bDqumyM/YwPVkcjLYnGesd2r/jxcObUc2ovwi6civrOP9ls+2M2PcEgisU5
         JGqA==
X-Forwarded-Encrypted: i=1; AL+hErELw04Jhq13HjOEBpjLVPq73KycmMGCYDPhA4I2j/mpdYByabPffhEM2npUSKNRhvK99maF0QaW2wiCxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFrvTeDzf5i62jzv5pV8fDzN5nN8uYZm51djCJWYwY4FA7x2rxH
	WbmGhicppDUy1aldDMDhq49w8/mQIuvG8qwR+AbJmSBCjgRq5VXUijNT
X-Gm-Gg: AZFdTZfc4XvNPhJjyEwxEJSsdA/5igNU3Bw7Etm0n5T2TudcNvlxmZrg+7pqVnr3bm7
	cndSfpDBO4TdRf6CW8y9nw3rYsqMSH0Fq42xMEqSZ/f/5B22f/YWpNZc6YUvNsGckn8qCzXLHxd
	/GNz8kDKnanib42r1kzSD5z5SmBld7uyaaNct5bfdumsWw4nmMTeOIkUBMTzqrPxUuaJ+DFJHf/
	v3h4/HuR/4T/1vLPdcaR+p2BPCcMbxE9XZ4RxdfDuJ+Yk36tALkqVtLCLmvnxrnv9Ns+x+X15HJ
	LN0Os0LEIUVd/nDThK35EibbQRvfsyatxW8nm1KkdXn7f86sUePuynrr8vBYKkH5W1CKxOLpYqB
	8iUPBcEwMt4QpTdWk9gtyyi5jP8P6lCDB3ve1JNoIvMLN6YWniqkZ/M5qz5+bq4g3/OekOpcx5A
	eowuBT1zKbwVPb68szvVhHyY5Ky3OsBWJx2Oqat8FsjLATkb59A6C9s/VhifhSXAhva3fwW5Uhx
	f5u2iIwc0j7mAvsUrwI4cQSxXbRjKyTKtA0GZ6bQVh6qfLMpz4PdfpS7kcqyxlTHysEJeri8JP8
	0rEmT8jI1POaYOnLOJ+KymQ7rlTEMMiP87fgru9rmRnw4oqLJ8NbDi0NuHRn1/eDI/JXcQUvzGr
	q4KTSh0IH+A46mF/CN/+wWAF71fayc2WpF2T5eymavff1WUA7Y2iuR1V0hps5phFKxOp6trqJuV
	C0pnZ89ZwXMQZ+axtOAzPGfGDIUm3iv26/F2T2NJIBZvNO9xlryJTcv7Kq1/Qn3Uir4UNOZplPm
	OBJ
X-Received: by 2002:a05:6808:13d6:b0:4e9:3412:14ac with SMTP id 5614622812f47-582425eae3fmr290055b6e.33.1797375353372;
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:42 -0700
Subject: [PATCH v4 3/8] dmaengine: sun4i: keep active byte count out of
 queued residue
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-3-e71a5e5a8994@gmail.com>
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

When a second transfer is queued on a virtual channel, querying its
residue can include the remaining byte count of the transfer already
running on the physical channel. That hardware count does not belong to
the queued cookie, so the reported residue can be wrong. The physical
channel pointer is also sampled before taking the virtual channel lock,
racing with completion and termination.

Read the physical channel pointer under the virtual channel lock and
use its byte count only when the queried descriptor's first promise is
the promise currently running. A queued descriptor then reports its
full remaining length.

Fixes: b096c1377d1e ("dmaengine: sun4i: Add support for the DMA engine on sun[457]i SoCs")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun4i-dma.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/sun4i-dma.c b/drivers/dma/sun4i-dma.c
index 776b3951ea1c..94f17ad15ba6 100644
--- a/drivers/dma/sun4i-dma.c
+++ b/drivers/dma/sun4i-dma.c
@@ -1047,7 +1047,7 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 					   struct dma_tx_state *state)
 {
 	struct sun4i_dma_vchan *vchan = to_sun4i_dma_vchan(chan);
-	struct sun4i_dma_pchan *pchan = vchan->pchan;
+	struct sun4i_dma_pchan *pchan;
 	struct sun4i_dma_contract *contract;
 	struct sun4i_dma_promise *promise;
 	struct virt_dma_desc *vd;
@@ -1075,7 +1075,8 @@ static enum dma_status sun4i_dma_tx_status(struct dma_chan *chan,
 	 */
 	promise = list_first_entry_or_null(&contract->demands,
 					   struct sun4i_dma_promise, list);
-	if (promise && pchan) {
+	pchan = vchan->pchan;
+	if (promise && pchan && promise == vchan->processing) {
 		bytes -= promise->len;
 		if (pchan->is_dedicated)
 			bytes += readl(pchan->base + SUN4I_DDMA_BYTE_COUNT_REG);

-- 
2.53.0

