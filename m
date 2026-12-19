Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797664998;
	b=ZFG9EYBnM3N5gmH+JlmpyHMMK+1RLZVpvcl43ZzhC8XTsD3/vBELnV5esAB23TQOyQm2
	 P1oqjB6qVGd5BRVTndgJ21knx0CtbZ3fBEny0vrWNTJCnN/6v43+vestp+KWjIGVZeKDd
	 atfqHwHWKjbr0Yotc2Dl4euqNKEgmi3+d7OBDRix5GCRuRUjZZhjCOkb3EaAkWo74qqVf
	 cueuvM4FQ+KOmWXdbagfry137d0YFD4hfArNOAvkwj1PSsQk2W7fhde2Udey5UPksBsWK
	 FHenDrSWcdHiIcqvwAboIhHufVTR/IUUp8tw70OyltR/rvV6uSgtnOXJO5+EA+vyZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797664998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
	b=2STYpbHqP5V3BPT8oG3CFSwzx529khX55xJvj5vC2OlM3damnK4YPRMiVYdJQTQtEmrd
	 XNrAHkXGHj677AYN1oSuZCBxAa3B01DsnRIA8g5GNuESN/GdOiMhvbW9Tuq8+e1S1qgyt
	 qHEswsgGb3e0rD/ThD/ngD3/YhgYrGZac4ITocA6vmYLNFwy231Mii+tnkckmt38qly7b
	 lLBzEd+/SYl6qKqArakUQDH8fQo79R5fEQZiMnuAFY/sTwJPuB0bcH10lBAIgxisxuvW8
	 QkYynF4tlE9vjX7pXiXLvhCdd6xkPw0Z9A8OvGUfSJ4fnMA26Rx/4AW7VLhhTNtWJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sogHsDRw;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47CA606A32D
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 07:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47CA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sogHsDRw
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8479f46ecd8so1171878a34.0
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 23:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797664997; x=1798269797; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=sogHsDRwdFPeo0oUDuUcRgrfAKNaNPfdqqe3oD7P2bbCSS0/HTyYfcULUj8WsWi8ay
         F/KQ0CAEWe2lrJRX+d9I6YBuiTvhasIAfVkXkA+bFNsQsqyflmL+VGLeoE6cbmXwBNqh
         nzCzmMkymSP24/l35G+ivuESVvPTdrfRGa8zKYOpZIj2wOSw3/HTMzkdEY9rmgC+AymG
         5Gw44q+uzUbkeppkMWYxhjLiq/THLdXdanYj27J5iq6tFdpsHD8OXeNg6n9you6VFGr6
         9cVpDl8/WBas6zDY44qWWtAtA94Vs3fwjktkZRZX6mLa5ueHlfe9Tca7XSLQet9j8YmX
         4cfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797664997; x=1798269797;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6aixAiZSl9+YHAbfI5qaNyhKedF6DZQRLOllJ6yb1vw=;
        b=IJ5EqnOwLr2NATwVNyuRl7BKTx2+dUbFbH6HMssraqfkSv4T4gosKhI3P/FokrPxXc
         UTT24nrCsgB8GoQ0gGUd8XB0V/g+P4aZhN0DZqYmaRvxNZSfr0vlPMgJJWwcoxct9xtt
         72OstbgMj+jqehnxQa20KGUTF9hhgjJcZEqvU4Aza0coFExWKueYiBNVEceEye0GrXKO
         iUGFINEtwQ2f6fPIIlRE17qW17gLmw9unNt1HLc9/v7qGDcalNbM7KrqUzZoa0zpguxv
         JTwPGVe1vDaS5Q6W3bcw/qBBla27yu4t3oPyWU7MwOxZ6rAEbqq5U1hePzTxNW0MzGEV
         PQPA==
X-Forwarded-Encrypted: i=1; AL+hErEwy6xq0+hMDBdM5OruICEdWu2wxu+YgtKJILmqVwESPkrldZnwWhldR5w4lWRk6dy+vZz8/krRe131kw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHXMmNpJWN5oY7mpdU57I2hPWDunzndALssg7N/fVxUAR2iM0m6
	4F4FRt973zAXmIelTKYKfL0pM6oh+dCknQfGlvSXiqARMgcGCpiY3gN6
X-Gm-Gg: AZFdTZdhyWd2IaAyTcRWvmtRNnBiF+RGB1VwIXTzZ9kuuGe7fyP2VKxEixP/EjeIQyL
	gRqFUZrBMJkp3H5vJ8MVItp52j0O+hZW6cl/wJkh3fweIjJ2M8uX7x3xB1BukpzK7P66g/9jRDe
	jBozcky+yeXB48E1+zycVngD3OKRu6PJCz25lX+8i0gwGICctn5BxzDcHpVgHLzK5mGY8DcJ5Cv
	4xDptYdLo+fkqgIM1W+dmuCD54wS1z3VZtHMSmAblmY+XNNkxoTpTq8EmboEmNZavr/IH824Ue2
	jE3f4l3o53M2V8RwKR4J6ZS0M80e4aeFleWd6vJceYHWVkbzv7SHQnFRVrUhL64rJLkD+6weJXw
	pRZDC8dRsbG0EXJHZhU953pklv8Hv2yndcBnq1TEKcf8Udy0xIkyDKxYNFoDhRfiaZuNYqOc4ir
	Iz4s8QhQUjZWPylnHgXrYe2MsXmfTvAwYPTD/HGx+/UEu7dcG1bXOd0V9eGaZizt4STqwO3Lvlk
	3H6+8PRikVUm8IbzTyqEo87d52ptAnVC2eoogdyriRS2ChsVSyy68bTKhU4avz6sP50WcEzL0QI
	wfbn5ui8yZU3EDsa/uwL1iuwygmk0+yh/9cWqNDDpjdfgqxn/ISkKJwv0UdJxUWQE9Mn7JVYxRL
	2ootdtI+OhB4fsH7ObfuA07IR8QHuXkJit8pMyFkb04IrnVj5pbJ4mYRw+O6XVjx7h/nhWc07BD
	7cNJb54eJIT9ZLIlKi78pVKOC4Sl4+pZBMAhlfjU8tyZl8Q+qHyzy0tmXuFi8jo84NuM6WUp94r
	7Q=
X-Received: by 2002:a05:6830:3149:b0:864:5046:a412 with SMTP id 46e09a7af769-8664e5a36dcmr373500a34.10.1797664996682;
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe60sm1055416a34.2.2026.12.18.23.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:23:16 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Sat, 19 Dec 2026 00:23:05 -0700
Message-Id: <20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz0rEMBAG8FdZcnYk/9t48j3EQ5JOdkebVppal
 KXvbroeLHuqMDB8MPy+ubKCE2FhT6crm3ChQuNQg3k4sXjxwxmBupqZ5NIKwRWUz5BprmvQBF3
 2EH3fBx/foaeEM2WERUCwwklueWhsYtX6mDDR163n5fU3V+gN47zh28WFyjxO37dHFrHd/bezj
 gAdjefWKMF1ej5nT/1jHDPbOhe5U4U5qkrgkELTSdM2XKb2XlV71R1VVVWVU8ZjMm0X3L2q/1R
 5/FddVWyEN2h865zeq+u6/gBe3lyF7gEAAA==
X-Change-ID: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Emilio_L=C3=B3pez?= <emilio@elopez.com.ar>, 
 Maxime Ripard <mripard@kernel.org>
Cc: dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

On Allwinner sun4i DMA controllers, a cyclic callback can still be
running when the driver frees its descriptor. Reusing a physical
channel can let an interrupt from the previous transfer complete a new
one or disable its interrupts. Queued-transfer residue can also include
the active transfer's hardware byte count.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch to completed channels and those waiting
for a physical channel.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v5:
- Document the retained descriptor's list requirement.
- Ignore masked IRQ status on both interrupt passes.
- Retry waiters only after a channel in their pool becomes available.
- Link to v4: https://patch.msgid.link/20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com

Changes in v4:
- Correct queued-transfer residue and cache cyclic residue before
  adding the interrupt-side virtual-channel lock.
- Batch completed-channel retirement and avoid claiming idle channels
  during redispatch.
- Track waiting channels so the IRQ handler can skip unrelated virtual
  channel locks.
- Reclaim non-cyclic descriptors at termination; defer only the active
  cyclic descriptor to avoid accumulation across repeated aborts.
- Rename the helper to vchan_terminate_engine_owned_descriptors()
  to describe which descriptors it retires (Frank Li).
- Split the READ_ONCE()/WRITE_ONCE() changes and the IRQ locking
  changes into separate patches (Frank Li).
- Rebase on dmaengine/fixes.
- Link to v3: https://patch.msgid.link/20261119-submit-sun4i-dma-callback-lifetime-v1-v3-0-3935aef58db9@gmail.com

Changes in v3:
- Leave prepared descriptors with the client during termination so they
  can still be submitted after synchronization, following Frank's review:
  https://lore.kernel.org/r/av8mu_ZFxNKSgFTK@SMW015318/
- Link to v2: https://patch.msgid.link/20261115-submit-sun4i-dma-callback-lifetime-v1-v2-0-fb7d258702f8@gmail.com

Changes in v2:
- Add a shared virt-dma descriptor-retirement helper before the sun4i
  fix, following Frank's review.
- Retain all collected descriptors until synchronization, avoiding
  provider-specific cyclic checks and preserving repeated termination.
- Retire pending IRQ state before physical-channel reuse and acknowledge
  events under the owning virtual channel's lock in a separate fix.
- Link to v1: https://patch.msgid.link/20261103-submit-sun4i-dma-callback-lifetime-v1-v1-1-4c5a0653104f@gmail.com

---
James Hilliard (8):
      dmaengine: virt-dma: share callback-safe descriptor retirement
      dmaengine: sun4i: mark lockless accesses to the physical channel owner
      dmaengine: sun4i: keep active byte count out of queued residue
      dmaengine: sun4i: cache cyclic residue outside the channel lock
      dmaengine: sun4i: serialize IRQ handling with channel termination
      dmaengine: sun4i: retain cyclic descriptors until callbacks drain
      dmaengine: sun4i: retire interrupt state before channel reuse
      dmaengine: sun4i: limit IRQ redispatch to channels needing service

 drivers/dma/sun4i-dma.c | 256 ++++++++++++++++++++++++++----------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 170 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

