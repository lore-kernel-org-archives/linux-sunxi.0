Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913825;
	b=Z1AhsUprSuXP6qJWluZ5Jq+8j6UMOn9xTkFddMe+SkIMCNfJgyBbvukZpSWcZMv/uWd+
	 hmNaIOCugp22Yyr0yp3hqAqgMc2z9VKX57fQxXr4KTL21aVtKeLHM2t4Es8DmIfpYqrRS
	 QgzTfB/mFmWyIhwvEDpXJ1pTGq5yhbe9S3bKKZUhIPcQSg186puJoPqJSYIOHBen0w/VM
	 JPMsiS2CCiIDvV1AQz6+jl5KfqljvdELzPlzOaCY/Hn5LBJkKBCBej0VS9Vih8FMipiea
	 CyMiUf8yTEB+Lc9bTFl9jL0O9eHaJbthXWIFNsnfd/A5wKOeofvZ8p9WHPYSCLXzR2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
	b=L9LJlGifbqWBWAEsMMvhTA8RTYWWHXFaf+cmc8upsQD6qh8GZIUY///bXnQDn1i29xza
	 F7h+b4AtdC8dz5ae5CjC3UGLgUtUvESpNRew2anMNjwLYikec9382nXouUwicPLSUbe/K
	 mZkxYDZd6N3E0jCl98vNxArpRBwOGH/tDe2VQnprPwHB6aWexhYzHdtrZS4XxPIIi6wcF
	 ink/ymKQeEvUWks41aoOvEteKSIMbODkIC1kgI23KzjGiWOBltOSLG650Mwn22M10zVbn
	 4FcJk5eX2/l3sDnbzr10PD3r9qWFf0Ay0xajhuRdp2t7CEX1IES+IKuf2Iwv0jEPQ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPSZN4eZ;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB51606A688
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB51606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPSZN4eZ
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8665653f0b6so6830939a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913823; x=1799518623; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=SPSZN4eZZkutKTkK81I+HPmB6QOmshJ8jsuJCjgrIdjOP9sqcs5URDvCsBVtyvr6Go
         8ILv8osxBbAUvMN6UKM4fC5EqV0ht5yeTKenLaJVfs90sUajiFCmY+ZY9PY/QvMD9tdU
         mkpSZkGzs1NevESDtXIvCYCYLPEeIJhPRjj4PFe6oKR4KBa0MoOuE/2ii4NbNPKaQsmQ
         6v9GACMDF5RzKHh58rv8dLdjRytNemfDxDgiDDYYLVdZDMkfDmD4nv+VwNVbUu8EST4/
         ycN6rn05HuUTXJ6XOvCIr0euwqXqSXb9uUFA5JDW4iDVNqdjvcCu5fU7Eb24CQqNTh/t
         T/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913823; x=1799518623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4to5WHdxJ8KUefh1sNQoRqA0FvtAYyRW+ciHxNB3fw0=;
        b=QoAp9h8ddoQ5RH4IuSUPPkgWFabql+8LKZwoJyccUJk1m2zxQWvBVfaERjEVrcqCSZ
         +J/vVguSgdIQLDHJGH0dJx+1i13uNth3e/pQ7CASU8lIWzi0Q1JeC3LufhPvdaSK3iUy
         ZCAq+Lnwot19UuCksboJS7HrFpyvfQrV2cbbFa9h/1YdmxnG/PfPDLFeus6yv2rOdkc+
         RyDS5UV52O070X0b9ydyMAIuzzWx623eQdAHLU/RmGCNalPUgUqRpVxe9JnOfX2WSIa1
         7vUXGAP/0j1jEEWas4pJ8CWofvyGg47BGGflC44vR0Ke/12fTvbj93JT000UzAz4mlz2
         EI6A==
X-Forwarded-Encrypted: i=1; AL+hErHQjobYg4BZQ2YNbI+e8RrzDcc0FHEkl5tL4SBfb6lStBPToPH32cx4wnZ0HDShoznF8Dg0RnpfZzNYoA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEOEakPZi37J9TNu7mSpPDB2aehg51LoLS2wlnjqUBW7dtEKUPr
	f+ZzcanLrNlEsSY+LgcTRymkds5jkACJhlZ0EZ/utVCzNenX8wmVWJy0
X-Gm-Gg: AZFdTZfCnidFpWBVpm4lnYV0XdZnjcdbZK7XBhKYYrCIL3jnDzSIvWNJtLo/LAKC6dB
	hAj1lmHW8CSL/9JqMmJBl61cRenfLvAaiXYJ/7JKaOx8jrzyw2uUjuqNbTdylG31fGzJCXU/Vuu
	k+nllt+n0nFbkc6EhqTlEGzkgKICYz1rDW/vrYt6rY8lTp4paMUKp1HXD2REiHN1b05QVNX6Jx5
	3fHzCQGacNTwpxfmO8Kneb0SvmndHzyMPaFfJqjrgtW0ytsAW2FZzq1BYxz/pMLr+9x/cFHLWQF
	Ca49wa7tKbYg8OqZBQ7MU8utqq/9dv87VS6N/fX1jJEybhx74q11esiq3U8OVU0soFO8FpMMBOE
	xXBfI2ZIjLdiWBJ9NRXkRgwZtcIBs5maBfDKeMFqJPCQJZ32CzifFsIKPJF4lCo4pMEQdksggZk
	lUEMKbn1u9/mrPkEbnMLnwZP8QBKC9CWLE4tgKwo8BzP+wK8fFGSP8GXUts/46z+aZrqXqefNbI
	NjMo2xkjCcdPj3IhOErieCRIEOWwTrGV1alY7JnVaa+Kc/yTYXO06tlepXHOMgjR24t+NT0UmUo
	uv3ehQ8QTsRlqyFT3IBaY+uB7rOdVv4hDIvUGhr5FGqM2DQnhh6mhOEe6Mwvq8YgZ/KOxcaLxVu
	TcMKLBrMw1Il8QeEoyYEdCYkjZGrsydCBsolM5eFJLQ17Sp8Ibz1yrPfx5JTKU4T0S5Hgtyu5ba
	kELdfkQ+b7ChDF9SMZuZsRyKzQ8v8L8nCn3ljuMuq36Op7buCfm4FbqJX+38ZYXU3ZrHrvMOVhb
	qw=
X-Received: by 2002:a05:6820:55da:10b0:724:59ff:1d50 with SMTP id 006d021491bc7-73ac8922186mr20753807eaf.81.1798913822921;
        Sat, 02 Jan 2027 10:17:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 02 Jan 2027 11:16:45 -0700
Subject: [PATCH v8 1/8] dmaengine: virt-dma: share callback-safe descriptor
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
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-1-cb3b152491ad@gmail.com>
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

