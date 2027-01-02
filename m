Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798913823;
	b=EwX/5DZPRuiYlx2iyYn70Bq1Fyn8HErXEoaTjEMximO+/XIfMD2akXIh3wqBluLwWydx
	 24kdptKm2X1yT1Ey51KDHiuba3MsQzxgIwFAhBrKVDTKSOyuFoPXypubqzpeN7lgZdb7o
	 O/GL21uP7shkwMRzE510FufqbS3i/nt9j5E6n3Rz4l4h0unIRSnDRxvGXfjj1TYIIL6ZU
	 ZW117lXBBpGJBx7AuiFIE876Kab1cdCCS3QjHghYX5txemLWI9NarucCg+JUJGQR1Eqg5
	 oWetJmCYUjbRTyI4FgU3wRLNikz7KFX+vfHbNkejsoWC/ycE7vmzc1ipTBE5oX0SE+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798913823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=hX4nQ3uSRVlMtv+bhqzeC364F6BJ1TwWxNcQpx7s4iY=;
	b=01mYLmVNmBheubiWe2rNlPtdoQMWwlaE5nkmci6o4SenSyEBE7XchABe8oR/mdHTnFKG
	 GweyovozKWk+kXkYx/THzpPCyXd42g/J6c1FyhG+QOvFQ6wk3zFGzaOwzvazpCB+1Y58g
	 siUnjL8Tay1rbwpOcaogbonXb7dnHxhLo28g+IMVCQKOZTNTzlXAseo5qQm7XRqWmihA3
	 Cyx5WP5l+mbn3uuPTVtK9CtctOKqTD6cN7k3Fr6TtPoaCYZ+54P4GcVen2MNEN/PcEKYw
	 6wplRoQmQ36RAyClRKF0l6Yfjr9rnUN7IBB9AZACIqS+4ON/PxLFnMMgAznpm8IxZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S5/j+6+I";
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E8D606A683
	for <linux-sunxi@lists.linux.dev>; Sat,  2 Jan 2027 18:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E8D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5/j+6+I
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4d7034a99a9so6041594b6e.3
        for <linux-sunxi@lists.linux.dev>; Sat, 02 Jan 2027 10:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798913822; x=1799518622; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hX4nQ3uSRVlMtv+bhqzeC364F6BJ1TwWxNcQpx7s4iY=;
        b=S5/j+6+I7mftSiA0+dqM6U9tDyM9FUq8Zme3uPKcNaF2sSj+zl6gdfOa2iagapHU58
         IRBnqny5t5Aq0SHmvz12rSwnO1MZUtkSphlAr30xMBpYNtaYHU6s/Zvjhl70ua6X2QSe
         QoN4fu3aEmtPL0Xfnza0vFW/hiO5xVluxC9jWqhbQDe38VU4RROmFbZAZqk2EOGu+pg5
         P5hReBrigjMG8JBHEKjh/QTDCj9PttC/kl9fPTLUzHNARjkUKlnUx9xgMT/BXofMFEhb
         qgn6sO0figQt0rZ0qVFnzKf2PduBVZcuk4SCwJREC6WTY6ju4nX/cWOaRluE6Ys3zMwK
         nhcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798913822; x=1799518622;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hX4nQ3uSRVlMtv+bhqzeC364F6BJ1TwWxNcQpx7s4iY=;
        b=CpxD4nSUH+lpc/MmEZ+b17jt0yNhxwyQwOIndzr7RHJzPJER95ua+iW3l2w1xPGcLP
         OWd9jJ3E9kiHRRPTqgUgiMVFrfVjQXJyNF2hgVfcF7pHE+yP1mFcBLL6SvnCPUxp28t1
         xo7Fnh+F3rckIILxIwAw1A0/6C6FBnrvHoblZp3n3zF4bCmybxh/mJUduMhyaC7UQh1e
         e8B1/fqOwdEQElsGMmqjJuKsIqbd0QP3IhHyGGDorLO4Mi7GqxciINTmO4AwGn2bXWej
         bzi1Yr/VXgjzAPCCyTtBgqpJ3v/E95s8NCZvLvreBdLDRFfOplgh1Jpz80nl0ZwPkfOd
         QBwg==
X-Forwarded-Encrypted: i=1; AL+hErFUvSfYqu5gQ2hmxkFA7sBQNVLvBisckvdtTkAqL2ygFehAuvVPiHP018GnH3DCtu8gEb3UYrjPdZ/dKA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHX+Jf6Cj19FF/5XInpA8UAAFeRINUsUQDRz9bNyfs54asCXzXk
	NZ/YPUIyKs4/Z3+hxMFFDamh6uHUw7PwCsl0GAFxZrci96bdvUU5RStJ
X-Gm-Gg: AZFdTZdNlnTFRHeXI48bedSCYhztGTBSDw3HSUOkmWaZhc1OTAgdZRjNrwLzvfd6i3N
	iTDI8uSi+aFgBnF6c9tdtmKeLNs+ja18k73OTDV0DcRPS4zjvdtRNcbWyZW1gL23IHM9ssvcgbN
	HJIbMnwVO8KI6w2pnRL4g6GXvF8C4ooEaLOihUVyF+Y859jkn7qK1/YpXAF7ntp529nFH1tcrGq
	tr3wy42EuVmBSzrPjv/Hs5AkzzKdgyNdQehk+fGFUJyWhuH7yqWfhFoijdjs2WMud6Dp0tASx/9
	QmHBO0i5w6WOMOj8XBPFT5IbA2rwFSfGE7mEdeVSr17Gj/O4xBOTLm9vY5+MrkCrnxfHiQfJIaz
	B4P9mKHovQgdDHRkRlItWBrTg3PA/eW8rojwA0BaFVWjxYK9iEEh/5RtR02jTq6PSdJ8Ah7lFQW
	IUgr9uE+oucgrTL+JRDAnq9TqJ3EsI5sEIB6VkcjIth3SZVHdpKw58D8CsaPA4xDQB5ris4BVM4
	2G+FKZg8seG+DrrzFfWJjB9okcROqnwyHE4RNhE7wi/OzWYIUgUe/YO2Tfjj5WbtcMfqJ+wjOpQ
	XFiwraQ6J4gJl/8LsmG8ARCRRhaorCIZnkcWEQhQxDf17XgUoWGjzCrCmmKkE5mhVIy2ZcSys2g
	x0GYSKQu7DJSv49PbO+9XkRWblm5G9g4HzqBiBqjSov0wxad1g6db4+W5eR7Jh4iruSMinaujaw
	mbhAxJIi2vIaxIcXEHi/GpOBKeIfLTso1y2WyLpGOfjQ5aSYltbb7SG4EdGoAG2oqPWXB3K4zmc
	VE=
X-Received: by 2002:a05:6808:c232:b0:53a:9d3c:caad with SMTP id 5614622812f47-5899cdb9638mr32575431b6e.25.1798913822045;
        Sat, 02 Jan 2027 10:17:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm31883681fac.11.2027.01.02.10.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 10:17:01 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v8 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Sat, 02 Jan 2027 11:16:44 -0700
Message-Id: <20270102-submit-sun4i-dma-callback-lifetime-v1-v8-0-cb3b152491ad@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XQy0rFMBAG4Fc5ZG0kt8nFle8hLnKZnBPtRdpal
 EPf3fS4sNZNhUD4YfjmZ65kxKHgSB5OVzLgXMbSdzXYuxOJF9+dkZZUMxFMaM6ZpON7aMtUv04
 VmlpPo2+a4OMrbUrGqbRIZ06D5k4wzYLRmVTrbcBcPm57np6/c4VeME4rvk5cyjj1w+etyMzXu
 f/urI9TFcEzDZIzlR/PrS/Nfexbsu6cxUblcFQVlNEcTBJgDRPZ7lW5Vd1RVVZVOgkeM9gU3F5
 VP6o43lVVFQ33gOCtc2qvwlY93BWqarI2yTktFPvTVW9UYY+quqo8gUVlTZDM71WzUSU/qpr1r
 ll4kBYzy7/UZVm+AKF393/wAgAA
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
the active transfer's hardware byte count. Terminating one transfer can
leave another virtual channel waiting for a physical channel idle.

Patch 1 adds a virt-dma helper for callback-safe descriptor retirement.
Patch 2 marks the lockless physical-channel owner lookup. Patches 3
and 4 correct queued-transfer residue and keep cyclic position queries
short under the channel lock. Patch 5 serializes interrupt handling with
termination. Patch 6 drains cyclic callbacks before reclaiming their
descriptors. Patch 7 retires interrupt state before channel reuse.
Patch 8 limits IRQ redispatch and wakes waiters after termination.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v8:
- Keep waiter removal and descriptor detachment under one channel-lock
  hold during resource release, so an already-selected dispatcher cannot
  restore stale waiting membership.
- Link to v7: https://patch.msgid.link/20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com

Changes in v7:
- Retain cyclic descriptors in the sun4i caller with vchan_terminate_vdesc(),
  leaving descriptor collection to the shared virt-dma helper.
- Add the Fixes tag for the termination waiter-stall fix.
- Stop waiter redispatch when the matching physical-channel pool is full,
  retaining unvisited waiters while still completing retired cookies.
- Preserve ascending channel order between waiters and completed owners.
- Remove canceled waiters from both pools, including on resource release,
  and recheck snapshot entries across cancellation and pool reassignment.
- Serialize OF endpoint and pool assignment with snapshot dispatch.
- Skip shared waiter cleanup when no issued descriptor remains, including
  termination after a completed transfer and idle resource release.
- Snapshot waiters in the retirement critical section, avoiding additional
  device-lock acquisitions when no waiter needs service.
- Skip the mitigation enable-register read when no IRQ status is pending.
- Explain the shared-IRQ latency cost of half-transfer locking.
- Link to v6: https://patch.msgid.link/20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com

Changes in v6:
- Ignore stale half-transfer status for contracts without half interrupts.
- Dispatch channels waiting on a physical slot freed by termination.
- Link to v5: https://patch.msgid.link/20261219-submit-sun4i-dma-callback-lifetime-v1-v5-0-7f67d9962409@gmail.com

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

 drivers/dma/sun4i-dma.c | 361 +++++++++++++++++++++++++++++++-----------------
 drivers/dma/virt-dma.h  |  28 +++-
 2 files changed, 264 insertions(+), 125 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

