Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733561;
	b=LdlKoJKMJoc4wlhqwpJKSTxHorekkIr9gGdZRvt5CYKoevlmLIzQdqr+xoP8y7Aefrjp
	 +QBZSH4iw4AfjPvkpLXHIyJhDo/rcjPJCWpk3dmOPXCHYqaDAuQtMp/4M3qGvOJmzna7F
	 fS13hGUvIBPZxfQn1KW10PkWXqwa1M619m1nKfxpPgFMvuA21COgIdiNwm5QiH8Skw/dY
	 P0gPBnG4xs6lHE+5JuUny5jHGrvdhHQKasuzZnHyPqivaLAqByM/SEOnYACrDZxCSxplV
	 Mues6RALPOnfTEbfb2IfJvZl0w/6mQ616YDtO86FjOWDGeMWdmfmWRjHhPt+sc6bxcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
	b=Kj30Z4PlyBPxM4IrB3ePhNeFQ+ZZybG23YMlmacxCoa0Z0Adhu8NY/CzlASGiI7AMEIo
	 f5rQvedOSKZ54x0eM6vGQ0HM9E93Cq19OYyEmeW9EpSwleguMCU/HQ9iHgKUwdGDYfwpX
	 Tc1f/FOoMfLacMNqbI5FbtbA8ft4p27T8n86i4U5Cm+TsM4RSTralqRDm0gHvgZoDThry
	 m+6eIPbhXyT/EvDPDSmK7E9XTCemOkO2fRd+luUCeoUmPnKjQ6twvCItAmOrlko/AJxSK
	 JLiTjdnhkwqAK6waVjx5szsk9GgnVz/9LAMvubewPUGLG1q4dJjGJCAx48w702/5d9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ei4/1cxP";
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C93606A689
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63C93606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei4/1cxP
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8665b74fb4fso5023487a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 08:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733560; x=1799338360; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=ei4/1cxPbxpqMczlmGo2puE82fq5sZeHZJXqXOiNCsWT24W2KWDA50QBOCfkH1yXPC
         SlZ3sJDn1ZMHPgIPPtYP+h5ZwWCaG5pqpxBpOlVjowZ5LRblYqigp7eT3cp5T68sa2OP
         SfSoeufCab94rxrwE5UQ5lzBtm8JAGroR/WIcZFPJqHb+KGk8vb3Ua/j3jdQRN6q/Tm+
         e6syR/sCT3bgwOTapSMomGjpi2fCMDqcrgG5GOcJl0HfpsD5rmdw9ru/0hJUR78KnMZB
         KPTAgWGqNSNPkQGr159v7BmrExc+Vc0r2PfFSgvrr/f7ge5nGvSOvVoWieUw+QJI4qua
         jdWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733560; x=1799338360;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=mDBAkPuq3P/k42PNtxkNKL1UiqhLYcf6SidX4mSuXQil5Uz+x4NfS+HCwqflDxyW1A
         k2eaWr8060Los/Pvwtwi2ptGGUqFTYkBMj3AjqhbYkrhPWvdeeWE3bpVRde7uC4UkrqK
         rxlg49k2SEOFVT6ooFMqWQm6FGyvrPaaXpjYMZOeq0i9KZiBC9d74rLuKl0BiTbQqj9I
         WP8ySlucPRr7oR7Xn096xDISDVLu1buB+Ly5o7yo8pAucLjdXoO1HZuJCV4HocBjs/23
         cxGq4KNWn6Lae7qWZ+oIySawJmd8EotZWwXRU8PxhJcKU0urT4waSARsSkiJCXeevxtT
         WZZg==
X-Forwarded-Encrypted: i=1; AL+hErE00lKcL84ADm3lToDq+jnZ8LPsNCJ/JTYEU4NYCfZpXAb0HEwFQ5C+bFvrMYyqk82NZjNlh1QxREZupQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF7cFBhkxoSdbne/jzVN+XGBqpL7cKa4hv5UNhD9CFLg90Ed3iD
	zgSbThsQ9ocCObNgF3uSqq/bfLzcwU3HzTx4p/xylyaRgB8ilUngHuT+
X-Gm-Gg: AZFdTZc/8F6N0tUm373uvggbF3/VeoWXSLzqX6F2bniPODkhOC6N38zAVsal7vkxE4x
	Ax13R+oXUGE5TysBJB7N2wAZhxY6AwU83bUXN+Ykiw9vGW6Yc5PpELaDcAmxJ0McfWpNug1fIWd
	iNNQjW3cKzCZdaYAlx7Bep3nZw+uuYCp0EBHFk4Sh56yihhppnlITyjQ91PUaCMvjHPr1GUgoUY
	KzQS4+8D1YMfm37LyGvqMY/pwkEhF6lUg31Yl0c4A9AA135Wg5RiY8zPZ6suhHYW6sD2llB3+q3
	by12Q7eMj15KoCmbU4vmZk1O6YeBYsqAhv+ZD7Bsoj+FvQ5mAflqUvhLhpKICwfoEApc7a8M1pP
	jzn6kPPvS5qXCXJo4QR8ia2XvU2gqaxntmoQSaz1QSO95JF5JQGsRY/Nd8d1Bau+rIWvmlY2EBy
	h/5tgIBSxGzEBPkPdOZOlfo4j/fIxcYMORJOLgUbEXXLMfNWX/2TGQ6Ikghwq42MlEGphEy3dkX
	McmSdhj2eFG3OdoOKhDeGAafIxWRcO9kntDYIejtchRO/YDgQUfpSxH0KKJO/y3cFMwyKqF1t3g
	Jp3C/dMEeyenxDpK3pZFa/k4NtL21pf0MyCRAUuo6/oYF5KQEw38IF0iJxfgHHF8ddnAdP3vK8z
	mzFA5/Cfnt4bbJvUw4ODPF6YKaoQQmfL3fkVB5a+gdXtH93/cGXGYfxqqqlJSWi787rcm7c2Eyq
	aCyI9oXMlvBzonWQ4fzO1ayPSuql82sXf+2qpJjzmwVF8yWWaO5TXIbFyClwfMVZk78YMaEAbUv
	a3e
X-Received: by 2002:a05:6820:c0d1:20b0:71d:fe7a:6240 with SMTP id 006d021491bc7-73ac78c409emr17121026eaf.65.1798733560347;
        Thu, 31 Dec 2026 08:12:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 31 Dec 2026 09:12:30 -0700
Subject: [PATCH v7 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-1-3f2a538ef0fa@gmail.com>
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

A cyclic callback can retain its descriptor after the tasklet drops the
virtual-channel lock. Collecting and freeing that descriptor during
atomic termination does not wait for the callback, and clearing
vc->cyclic alone only cancels a callback which has not started.

Add vchan_terminate_engine_owned_descriptors() to clear a pending
cyclic callback and collect submitted, issued and completed descriptors
for immediate reclamation. Drivers first put descriptors still needed
by callbacks on desc_terminated with vchan_terminate_vdesc(). Leave that
list for vchan_synchronize() to reclaim after callbacks drain. The tasklet
remains responsible for descriptors it has already detached.

Leave prepared descriptors on desc_allocated: the client still owns
them and may submit them after terminating earlier work. Freeing
channel resources, unlike termination, still releases these
descriptors.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/virt-dma.h | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/dma/virt-dma.h b/drivers/dma/virt-dma.h
index abf2ae737c30..41d7ab557f5c 100644
--- a/drivers/dma/virt-dma.h
+++ b/drivers/dma/virt-dma.h
@@ -163,6 +163,32 @@ static inline void vchan_terminate_vdesc(struct virt_dma_desc *vd)
 		vc->cyclic = NULL;
 }
 
+/**
+ * vchan_terminate_engine_owned_descriptors - retire work until callbacks drain
+ * @vc: virtual channel to terminate
+ * @head: receives descriptors which can be freed immediately
+ *
+ * The caller must hold vc.lock and prevent further callback publication.
+ * Before calling, detach any descriptors still needed by callbacks and retain
+ * them with vchan_terminate_vdesc(). They stay on desc_terminated until
+ * vchan_synchronize() drains callbacks.
+ *
+ * Clear any pending cyclic callback and move submitted, issued and completed
+ * descriptors to @head. The caller may free @head after dropping vc.lock.
+ * Prepared descriptors remain available for submission. The completion tasklet
+ * owns descriptors it already detached.
+ */
+static inline void vchan_terminate_engine_owned_descriptors(struct virt_dma_chan *vc,
+		struct list_head *head)
+{
+	lockdep_assert_held(&vc->lock);
+
+	vc->cyclic = NULL;
+	list_splice_tail_init(&vc->desc_submitted, head);
+	list_splice_tail_init(&vc->desc_issued, head);
+	list_splice_tail_init(&vc->desc_completed, head);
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

