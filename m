Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664999;
	b=yrl/+hIIBQVRu4scwOmiXoVjxBcqmoM+p1sw43JXG7f+u7BFYvZQi7EGNQteYs4FBdaE
	 VOBTPxKgBQAiIFW0hFCTjgmVXnYFz1v7VP5aGNbYz0jdXsvKO734vcgAmVc4Qr6uaTAOU
	 L69HecBY4CjMCYzQCd2FNuuqGCmtFcxbcHmym4/3GENCyBFGa+eY70pynQaLWK7bXiALQ
	 J7pEyQc8A09eDgz6EMW02WXE2T3qOC1QK6UdCWje3kfbnhPa43w6WjIkmPOUPt3vwb63w
	 AhGSpKCvtIYuf/+PgRJcH3lSqf4gVBm3yAPv5ukCGmiVMD0NSYExCtCydGMo7qcxTBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
	b=kv/HMAD+fBlAkmw1G4ooizH13HVEjeUMnjM7luZZtrrqELSAIPYAidy4aRMD/IeKQ5Yf
	 Bv8Z5vVAbiyTR1cvW34gpMfauplXspmrm0qfIBZKR9mIRMfn9FjbCyYg5g77UZL8w1pSJ
	 s663XEl08YwfV7zK7BFRGogIJxNbQ8nawpMQfLRqOPlD//YTTnFCCn0iW7TUMgaA3l30Z
	 mPiSIUfL28rMYaDQlKigc4QYar+CijTbPQObnEZIytx9VBxRZmFytYU/QeNeo4QQn1iRa
	 bE4zLUu2YIqIAUuCIDz8Qlc6vPLfPR/jvLiDrOuhRSfzQThoDO7x3WkOxy+uIkanR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVJ9adEH;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FBE606A33D
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21FBE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVJ9adEH
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866259bd6eeso1756656a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664998; x=1798269798; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=kVJ9adEHKk+p9es+q3RnFvLfJau5400HvF1R9PKvHNgla56NXcFd1YDvXf2yletZGA
         Mq5IdM+67104XrO0xa+gxkKeQovbxI0/gpIYvttBRPFyMjj6zRupJFMfTQNXL1Wklv/e
         Vy5MfbQ4JGi8iI0/n+iDfRtB/lEMwtEYAvvQqh+WMrrK7Omxq/SRn/U5tV5V1hfK1XLA
         wQTEKi3PDL2SYwB7u93CAuHC5WOZVDXmv81j/aMkGl60cRoo97gpovvlKnsV5ZAy0a1s
         593YId4Ji3x3KzbBB4ztuVNFoUE94n6OD52c9By4PKdzoAPpFeGqN9fI9wMK0E89tuCG
         wUQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664998; x=1798269798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=l7nravsstnUP4K5eXnF4KH7vDffvGZJpJiDa75tKkwpqu0d5v19WiY3wbxqBaflJmS
         PIM3w6+cRBOTtgSad5kx5bBEHfJOwnUvXRtqhCQXdLZ7vNS4h+1KShNDI2/ibWphdS2L
         HvpbmjiZ6iH6kh6a9E+VkvjOwPi/zTk4w2Nq/gHfFzsVT6Oi/81oakEqDB8AA+2GypuN
         j16OPzYH9e3Sk+Dgbk34V7tpWsL53ajPOUobO4LqfhbHzeatWAOCAIG0iyB8XGOndryr
         2SNMlmXfFQ24sPDLuuYCtxH+Ui5HBdZfi8YCJJxw93Utuc7ShqVkhZlfye3qF6JUQuCj
         NEOA==
X-Forwarded-Encrypted: i=1; AL+hErFTPoacolqT66TXmjWgEtLRXNtuxlox/kSYt0GudB5n3ezF2ngiI9comoNY1ACyGngAOj6GTTFP9quNOg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGWX0PV75F8WWurBeGpMQ92oKaX6q6hSsFzG7No6b3gBW18q5Do
	c5LkRu+hVwkrksR5lBLVTSQzESNRRHj+iHG7ZoV3g3jIiRGTrIotMvO4
X-Gm-Gg: AZFdTZdnH/zU638x+3w5XN4F7HR3z3OFpNYNyWXxbIxHpbFXRgKIYoHi023NfNGQ5FD
	XgoLuyRjEWhlVslr/OApzU7pHf/U9ioHe308aLD5jA+v5gwPJfGF7UVHAAz7LS6X9vS6ynUqpbI
	wWHp813EH3WuwtXrVbijV/vSyWbRLXsQOTy2ES3Qrc3uFX45dMjepCOP3Z40CMTxRbN4MqnnEn0
	J7h81rLK1yaKrEYEKMmG2zAaiyhkXWOTKVb6vnpSf3oufnQQFx6Cg20YfCWtuKPRzMtPG7ZzDUD
	wet028mMPfzsQtZBqB0lysYUMOK752S0T+ixgqBfabwGZcRw+RU4s9vEE9vV4IOLph9Oqken4BU
	26HLJ+e6NoL/dqWxCGiPY5otWTPShzToCEpFS6Ci17dlnBskGPf0A3zMaRRpkziSTc9hf2WDezE
	s9FHYe4x1Rxjoetk0fA+6ZCi2MchMBD6+HxDFS92J6BrEQEPTf5coYqmxMRjCrvyz70ZgwWEHKu
	OfKcOTevQiL5RZGHlDZVWLGeyGlgvlsnQTw+LPCGp55mx6B69cOWV50zak4enUiukD1mNw0KY5X
	VbitqhSSbbz2594TKp79iSRSsPOroF2zLnBXIVK5egIags6UmmVEOIcQB5NV7OqDiU5V1F0iVqT
	wMMxS1Rjt+sXhVn1DmtwIMLLXfTp+pYNqjV4sa+lQQgPFlNbpp5lMeZteEE1QlN7GWYrHCLqcYC
	MNWrtyveZ6Ncp1rw01qs20HRBsqWSJuYX0QZcLMH8sNVEhI1p9rh+mWkPt9JlUmgVje5QoivQQM
	AA=
X-Received: by 2002:a05:6830:4492:b0:862:bda5:b876 with SMTP id 46e09a7af769-8664ba7cce2mr822314a34.12.1797664997961;
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 00:23:06 -0700
Subject: [PATCH v5 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-1-7f67d9962409@gmail.com>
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
 drivers/dma/virt-dma.h | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..5d47c330633b 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,34 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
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
+ * descriptors it already detached. If @retained is non-NULL, its node must
+ * still be linked on a list, or have been detached with list_del_init(),
+ * because it is moved to desc_terminated with list_move_tail().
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
@@ -232,7 +260,7 @@ static inline const char *vchan_chan_name(struct virt_dma_chan *vc)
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

