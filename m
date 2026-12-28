Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491689;
	b=enZbfhJUqmRKHL5azG2ChfCHz0nwTN+yaZvAkwRFLt6fywEeabtNNUEjAmYyidvIzRiF
	 KnZwV820v+MnM0BGyNG6i+boYQrJBPgs/adMA1UuvgEHsQienv1kAYnEJW8U44xp3bpXS
	 NaUmbNmy7eGkZBVyKKgTPcz4RXrRqrWGA2RyqvZjdsh2a9cGoCSDU4MFQumtw6ReSvSh6
	 /AOaTU9nSOUsT34dZtVDJHTyFgW9vibpy34nJQxOnOP3qg6Kz4oEM88SDWSiF27SuybZT
	 43iXO8e3cQHYMVmGPmawOtnBOojgZjhMxgsz/E+zUN5OXHw4x3Hg5bHMSVA4u4cjjDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
	b=ZqEsCRbP4AOP4GrDJVLhTBXwU9SQiPkQPNbf5swsScz19Ivc8yyI/QddYAWduf/09qhY
	 E2f9AZjha+943YkUTjLlv8ahbWsnA6zTgEpft/Sai5/bWWAWBO1whmlmg4ntC7e/I9Ym3
	 8a8j7bKnaEZqIW4GXIMt/wK2Z2wG8YdzSY+385ZxjUw3HC6Jt0uT2S4EONZI/KaZ7ML0y
	 +5Qa3SwYyD2A+I6wMo2SIVyugGrlolrdoymBYi8MMz71UHO6aj9rztJBA+WbMhn7KFphE
	 H0W1BXtyCr+vFl8LKu590L1BHbs7Tkr9h7krtnpCMUgvKC4GySt4SPen8VqlXXXF2jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ee5nJHeb;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC041606A68D
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC041606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ee5nJHeb
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71e0105c82aso2831002eaf.0
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491687; x=1799096487; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=ee5nJHebzBmwLT4J4hvmg/ibXyPMMGSm9WHlYrEcaFXHnBBHe2x4/nsdsBU2NGwzUd
         7JEVxGjD74Y63GbkqtpRHd/8nCvFSoohhIMTP4qzmR65A/dO+HNV8tTz1ks8Kma6/ITO
         39TGWLfM0335nOOSSmUABTtwszo9K/XUjvxe6VjVpAkhoM9ksP2le7jDSIc5RKFrWHyK
         DaK3Gu8fU/qZf2ODIU2BWCtsbgJV+DelHwJb1LQfkNO9XuJAJh8Kx0suM9zPZSQ8w8fh
         beiHgHfVKanx63BR7h1LgKCRwcwnkpzbqobgV8G/cd26xyldQxMu10tQSClIlAA+SqFt
         ncQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491687; x=1799096487;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yGKs+QiCYqXjShBBnxqMESRmgo35ri4FYeUf0JFkmhY=;
        b=n1VXBN4S2mNA5S0GXGXkPjxpS4t8NzYEMrgtjzKgdj6AtvvL8JzlEHnJLSQTI+yiVA
         luDAhzg74mEgToTpgeSywl02qRvGza3UB7xokUaH+ROEzSHysGELx68FVymPToXXTz8c
         atubvxt0uDN9+o41Z/Hp97zIqJJw/YVnkeLgxpv48gKQ4IVcSVRey41GYc0B4Xj+UCOZ
         Xhny4SdHru3JwrHShRrX763sBBQXfNNTAUT1fgGZOZRbH63sL7X5bwUy/pOVpWMgo5tm
         ZjPVJ5y2sFPAdgAefBWlwoqkSShHhyKO9O72KiIkBIZmb3UALRbeyUpNAHfrJHTCd7tp
         tnJA==
X-Forwarded-Encrypted: i=1; AL+hErEOQzhmLPxFLFW81l61fAdDlkEyn+vFB3CruviGBEzVuoYnIDH5DVo6j+duP2/Enqc5Y+3ZVLiSKsMt8A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHbaer5rCAybhEaxBRULFEK4JudLOElb5wPdnqGTLfypSWU/GBw
	MHRuKPMa2PB3HmWDIEsoAFiigeB7Gvh4VHS6avu046FD0xjuxScI3nNN
X-Gm-Gg: AZFdTZdln10QK0A1uPJEMxqFmcht/WOJAXqoj9W/XtQTxeeZtQ+GT6LEiEsZufqs50y
	pca4u8SU2q7e2dPcuoVDEQ5Dv6OaZMSJAsQKspaW6RDSvMkY0Y64o0GruOx2PgwWVgGf//LTlwp
	eJ4RQtW5QkNIsohf6IoWtI8V8R9NvKwBSkXg9SLT1XCbAgUGt2R3/hpmbrgRKUCkBCsKzsK8hTZ
	i+XdaDmCYNiG/AVFQSF9aY3Tiqideh+iBFFVVK5yl7eWW25vCnRgcbJEm0HUH+2SAdtjK5IftxE
	X88l0qhmKJ+hi0Vb2awpTIYDrt0zrNk61I2YbgYvhFlDaGF0T+zFukyEG25M7FZmmpk4mVaFKMD
	pOXaw+nbC/VcK4Dznh2NNxYFLRspG3iYsQAY2E58JMLzI2HJ1DDw2Bbi6Kykae32TqkQp/vYttN
	vh2tyg77VXXjbXK67rklItYy8zS/NaYmKWDdNs/is8EYk7t5gP7WNVkNOgYXfH9OCptbFl2e29E
	9YnpipK+6rmRs9dRcvlqIG429nUpkhv00UlSJuayRTQzOUGaL23WMaB5/mZ31jgBLi/e2rZUkcl
	6y0tTCHcyfZuaXsYMni15/CwpVJeeheuAtbaCorUMhVcMjkhSk895ZR57NsmD8fyOxNYdEtuQ4H
	V2ifC1MMdF/d1TJBWcIMcaFPfGlcIr0N8Z67LOipsjBKvyWuTgPkK9sY/C91TiD6UZHj+ohwYo4
	oPh+W62NnWQW133ylBQ41VJiXVmMNqljF+/mdZ3bXankm+toy7i2+bGxkkSbmubJrhn9y/zcfBy
	5de
X-Received: by 2002:a05:6820:2206:b0:720:c441:597f with SMTP id 006d021491bc7-73ac5715270mr16561240eaf.43.1798491687392;
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 14:00:57 -0700
Subject: [PATCH v6 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-1-1d58e487b30a@gmail.com>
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

