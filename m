Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375352;
	b=tTrVSJOyAswweMVTlQTRNItZRpbdPE8J5GZZN3C0plC+nfKJvYAnl6+DSebLSLT4fgvx
	 pbUevRutqPDzQXPqVH6Wb4rQWmXYM6fXaBP27GcklYYKenCx1cY5YpRyseMoOJSjo7dpZ
	 ekdVXCzEeZZo/BPjBnj+0tlUoxGhN4sLMmNbtWtdkwgzknaIRcxoJj+XXRof365Qi7jvE
	 GwLGHHufHjYwW3b9CCNa0GksZzXmqBa7yAT217ulUlqxcUTQJptlBxj45P10g72hI5/Yq
	 D6ozyjsTPeYuxBumycLuofw0bA8A6wd5Xov5pxU0iwyNUghLIjLLjNQEYXWUCXhVuEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
	b=HRBRoM3z0WKKx2uA4nbpkukAhJ9SiP3dKtTXPUHUr9evtCjrzbZEIqWmQqkK01spNckP
	 ucW1Xrj+hnhMyj2A9afcfppSP1iP5K8rgG2GyC5vobnomxMm7HeHiVyXXMKwZw9TVfDp7
	 TenU4H24foGXeVaz/xJZ6gz6bJUgLFn1ONmD0KSsR3Jz4E4R6lIyiINzL9/8i0AIQR6Oy
	 BS8P/28ovJqybjM6tMOxZT21eVtO6QQ5l7ENfhSfNwWH6/OwxhilwEJCWzvv/IWPPnQHr
	 1iCXT5esjWx44RhyGaijvnWFialPVmsjGUDQpaFYLaX/n3YV/lrO9Ueju8eugc+6fig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6I2b1Yv;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587B3606A32C
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587B3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n6I2b1Yv
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-4e4a4d77e5bso1124912b6e.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375351; x=1797980151; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=n6I2b1YvHc3QVMBT/eRuFskovrWa8IxkeDmD97KWUN69ukPpXuLC43ajMsK01us+FB
         m9hfaGhFRBTP/a+7Pq7Cq95cIsUkIvfmAJvVtBxReHp3dKL9L4GeR+DtQjGtgjUBYXr4
         xBpXorGRhIHY9kUE5iUtq/2fLmEcgPFjJjy3KwHuiWpl2WKtt22ykuhYbedW28mWkJh/
         EOFfT6hv/pPeXW/OaNSeWWoN9GuKp57oE84ROzOw/qWAumIjqV39kQfcZMeQt0tFoD0l
         faJVvE3ku/bazcmvSOmNpOFnvuZlbGm/4YbSxEbfc0L/XVSF8ib0949hD9Eg9oyVzveI
         3Q6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375351; x=1797980151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=he/ugDU0FWSagobQ5xLsKSAwKwN1rm8DdrUwrlnzY+I=;
        b=yACBE8JUeOWcfZY/DHosYfzNFcmb7LCapNR3bnXJRkvj6Xomj+tzyIJeDrps8epGHR
         mkOUBzCE7qbOjl1q/Hj7ylGfb8hLjJPhz3mUeJewNxlLGlbraExjwqNL1cbe5MYG5zb8
         64K8KkDgjFUVRMOZKvEp1RDZhjiB4SrLLvmpGMqpP0ArKpEqVVOfQ/XNWinstq0wAW2X
         wLVLzreUfynwNa/XUnSSBFK5TJEjtu2NerALQEXwUTNOLToztM4dXTvbB5e+QiLyvjtX
         nEI0Stb/p2KA2WsRxgtH5xyZ9IH/x7/uvMN4B0zCosAnTd7ukRYObTsGTRJu/F7WZtI5
         kubA==
X-Forwarded-Encrypted: i=1; AL+hErF4fiV17im56vlt7h3guAw2Ml6WxNazZ0GHI7w6FwFY2lOVBG1jHb6ZmYiJHhCr+ICR5FK5+e5Ip8Zk3w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFAB4TqcAHoiZIUKLagOA77KwT4Rlc8gUno0lZXHMGUdxzdw/qT
	naIs7xD+OWyrdK6Butmyte3lPYjquWuVp7hFeyl8R44k0iz//TIDVFRG
X-Gm-Gg: AZFdTZct4Oq7PNYdZfHYYFYLFwiudhKZI1TYYDXwLlStCgj3A28/cAZYR0cnpjsMGuN
	6hfTChi0Wen9P1fLqO18v8uCSXumxOpK9fSwrCYwBOyrUstCtl+nTBQFm2B2rxrxCHqO3aXed2Y
	vG1jDxLNbAxX1K19vYX25cbeeZag9TX7ID0n9aRhT0vk/alFzynpgNfxoPRMS4bROJSGo/gRhW+
	09EBks4wmxdQG6c7a4wV618kkS5fZ1JrgiRCUKByDADf+5TPW3IAKCKppjJjFwuIWF025b/v0w+
	/UW9p++vUWO2n87TEC+KGLJZf99vOJ5rETPRcL2ldCi1Gp/DwdbhW0IHEapjSIsGB5vx3uQXOUD
	p3CnkxPZcFkqP4YpoRraLV849bk4sA3B7lZqEKWzsgCPOi6fFeGIOWBPc67E5CTYo4md9DbkjDe
	HtPrt0s7pxg0xdOiwn5KQ19KBfUawLndgVFXFcGUdwbe2c30woAFLvhfoiqRVcZNW10zpPJ5cTW
	uFynJMhTLf1HbqY7bjgw8dnjSZKwXXQugzPlsJnvlokn1cv1+3nZxBIFToRvWfkVLREm/o/KFZG
	web55fc8uefF58WnI5l+Nxl3ZzuX2hAi+KLQvAYFqvdlHiPJUQF+QewS+vE48/KMleLZL/bdSFP
	UuTtGgmjMyT06ZejutmgpPyjPhcjOiSibkl8BCkZtCqL3g22/T7Uhv+/+fSchSt5fh9m4daHw/U
	h+VdU7l3qMymKHw8gBhFaQ9hU8Yp7pxEzZG4wHPoFcdeTXB1WswUdSUm0F12p0Zy0QALh8sDddB
	NwPOyi7ogSvu+YfdkBWHJW1tRU=
X-Received: by 2002:a05:6808:c121:b0:4a4:64b0:bf5e with SMTP id 5614622812f47-5824280957fmr196492b6e.2.1797375351027;
        Tue, 15 Dec 2026 14:55:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 15:55:40 -0700
Subject: [PATCH v4 1/8] dmaengine: virt-dma: share callback-safe descriptor
 retirement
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
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-1-e71a5e5a8994@gmail.com>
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

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed
descriptors. Retain the active cyclic descriptor until synchronization
drains callbacks, while returning the other collected descriptors for
immediate reclamation. The tasklet remains responsible for descriptors
it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..6fbee63d0e16 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @retained: active descriptor which may still be used by a callback
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Submitted, issued and completed descriptors are moved to @head, except for
+ * @retained, which stays on desc_terminated until vchan_synchronize() drains
+ * callbacks. The caller may free @head after dropping vc.lock. Prepared
+ * descriptors remain available for submission. The completion tasklet owns
+ * descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct virt_dma_desc *retained, struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
+	if (retained)
+		list_move_tail(&retained->node, &vc->desc_terminated);
+}
+
 /**
  * vchan_next_desc - peek at the next descriptor to be processed
  * @vc: virtual channel to obtain descriptor from
@@ -232,7 +258,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
  * Makes sure that all scheduled or active callbacks have finished running. For
  * proper operation the caller has to ensure that no new callbacks are scheduled
  * after the invocation of this function started.
- * Free up the terminated cyclic descriptor to prevent memory leakage.
+ * Free or recycle terminated descriptors after their callbacks have drained.
  */
 static inline void vchan_synchronize(struct virt_dma_chan *vc)
 {

-- 
2.53.0

