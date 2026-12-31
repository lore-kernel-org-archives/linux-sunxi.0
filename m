Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733560;
	b=NWXmrfvGOPy/mZpMy1BB2qhHbvv828MhBPeyIbFHo8SjPmkgHPQSdQvRPSBQeFTiOgUo
	 l4zhcmIvHI06SDzeMKZJV/sz/xQ9Grb+8aUq2EdrwebJHGE7qR8Z3PapZq/NdXxb1NySS
	 eE2WTEX8boPXJrJxyb9K90L5D+e/J9ow4oz1ABxwypTJ1yZmPu9Z7okC/ZjrSTyQJHfxh
	 UpnECfrOhovJ+WgvQWulvzqI2z5BVdFaXlRdP8/zQ8vr1C4W+gZFu4HJH6ECz2NPjRdBw
	 OEn3GC5NBPWNtEihYetuPZSFfjnEDRVnlewCsFONE5x/Fk8EyPhpN9hOmc0+M/VLoCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
	b=SrJSkf8Y4Y6ohvjw6ARRftozxlqCxQ/WzTeoDQMsaJczvujhUEUU8EPyu4co5UHjEtCJ
	 +1JbxVP5XLbQWqdiD/fnT0t+sEVb2v9l5VxH3I88T1FItJUKl8H11virRjeVmDgf43tTz
	 kV9uwfPGO4q8ify3kUrpWwfN/F+YbMApvNqo+b/RiimKSH+PwvbFMs98mMM7+k8IHeuUr
	 V1jfoPoHeLLnEXgoocImdfYBU6s9VJgSPEiNbjfFtC8RTxP10HliF6xOfupgk74BhUq5M
	 upyp33UI+lXnQcOMTmEwSgrWMIZsFJw+MKNb2sWA+FM9KyVggmshaRRYXbnyH6gzRbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImnSdURr;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D194606A684
	for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D194606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImnSdURr
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866c0001811so3495674a34.3
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 08:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798733559; x=1799338359; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
        b=ImnSdURr0U/hOAfnY3ruEu2QESEsenavNUtlWASvb27NVZVqofPp6F+urndEco5EPt
         cwf/oczLnGyQqrb3ILAzWSVLmB3V/7Xu3k88Ps8I+ZNvDsEHwWIm9guIGdLjmyeUtGEC
         vo5U+LNPLI45RhmPVMpXPPLMFWkcYLm3ghsyNsVviJ51E+bTr36fFuEZsRCtjSOpxLnD
         ED2c6ib9beByh7lOvCerBOA/JIAJieodgRKlWH7r1r/pki7ncR7oBdezgbidarLzNXPZ
         pcvrYfhLN4yltNU1QzMuPMnGMLH1pnIJopPARNZ6DczSweGvS1CqMWm33ONqZEooltgw
         pm7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798733559; x=1799338359;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r0Z1HFGrF4kewz86hSeyBZ4D96rdqO7ehmQCI34vsW8=;
        b=LSElAALmsnBMxsfE2tdfyBR+H4cbtLjMeCqClkP6tspbfnS9eifZsA3pppC/21yUmC
         DXMFzLzKgnbEqcPZ9+Z8Qds7rt2dwr5zESBlvckgp9xfTd8rFVaJe+xxXK1mEiyR6s59
         qH+WGzB94TdtG8Hb/dFrk2yoOcLKzY1sgtCPIUhrd8bs5lJT8aWVcSR4pn5KGXA5ItRY
         4oJg6HLfntPOzWWonQFloCCIrsg6jqU0OfK6W32ohJtDoMktXtDumcaIiSl+XFjUTD9q
         36kPO5UXrsHu3wbQT6YrVHf7sgMM7yWlu0f1XmZvui1PyM8fcm2oUquDrNmGWZ543NVl
         6diQ==
X-Forwarded-Encrypted: i=1; AL+hErERzbFi/PRcIRnQodH6bXFWV746DXBvWzTmhkchO4+pUFiiorzm6PglLDHY9ItIkGuz3yEdJKFvLZ8E9w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHskbWYAFfgjnOuSqFe6Qh08dAVEXhUP25cXpV/+64pOnRaz0LH
	2IjWkGRyIfRLo9K1RRAnhrWUPcrE5m+T6Ycj4T8O61NhWedsevPU2LyD
X-Gm-Gg: AZFdTZfkknuLlaE/moon5C5tc3yigWBgWsHPX8So3hobI6FYK1fkDE9fTvzbMdLMnTH
	DOiylFP/1FKyIoeKoWv9e2D3Z9n1HXVtD6feC6sRj6ZSZHStczHfKmZam9huIggW/5dRNtu1pR1
	ZgqMd3pI+xNNAOwSTiJn7KkIqZalNwtq5GhwwPx2djpHGaNNPoGiUHKwH3oUbNGDIceBz3KgFHq
	9LvBp93y+ZO8xMYb01kzp6mlwl683f7YotN1ygKPjB0L8/RMzTc1tzCunAtGB5clvG1GqJtxPr2
	JMFhtUaTvnI9GG1tIez/ke5r3uovDKlUPUBBe7CAB+hesBQk8L1d5Ei9PwHNqnQLhdTqe9UVf9Y
	94KjDfqUU6pe8CrCulKce4fYT9q1SjveCCX98BphSBa8SFF97rO8g5N+fZpI+9EP0z3fCz5oL1p
	7KyoNOHXhCfpEDZjBbfXZhfpLGuJv2PdihHYFRegLFNoaGF7Tpi2Rxs2daDP7qEpxj6+mA4NPVP
	cUnjIMyyecR25k5W5Fu3LO/PoMfptmSb8hR8+wVidi8FlVV53pzUit1A2XX27J48t0Yt88Xj9ZV
	iXaFtpEEFtxL14DjewqtLX+8jh7ttM8yXgA6U6B29EnZ7xZ6cU8WqnWvO+LwHWDmcZzLCaX9wCU
	pqU1lJwxbtpIj98cSKhCNjxjg6Za5SRpHOe/4XKKWKMsY9FbOFlJ/TSYojw3tBe8OqoK+1nKsKe
	PkL9cSP8rfGEmaMaDmez4QhsXpOGsP9Gynpy2lBj7bWSeLLb4JuhYScrDizuNjcbYyOcUnPgHXU
	C4djt1QFmMEKzG8Avjet2h8Rg==
X-Received: by 2002:a05:6820:1509:b0:73c:4ac4:7f05 with SMTP id 006d021491bc7-73c4ac48017mr20023047eaf.27.1798733559302;
        Thu, 31 Dec 2026 08:12:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm35151550a34.19.2026.12.31.08.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:12:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Thu, 31 Dec 2026 09:12:29 -0700
Message-Id: <20261231-submit-sun4i-dma-callback-lifetime-v1-v7-0-3f2a538ef0fa@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOy0rEMBQG4FcZsjaS28llVr6HuMjlZCbai7S1K
 EPf3XRcWOqmQiD8cPj+/0ZGHAqO5Hy6kQHnMpa+q8E8nEi8+u6CtKSaiWBCc84kHT9CW6b6dar
 Q1HoafdMEH99oUzJOpUU6cxo0d4JpFozOpFrvA+byee95fvnJFXrFOK34enEt49QPX/chM1/v/
 ttZH6cqgmcaJGcqP11aX5rH2Ldk7ZzFRuVwVBWU0RxMEmANE9nuVblV3VFVVlU6CR4z2BTcXlW
 /qji+VVUVDfeA4K1zaq/CVj28FapqsjbJOS0U+7NVb1Rhj6q6qjyBRWVNkMxv1WVZvgHID7S9m
 gIAAA==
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

 drivers/dma/sun4i-dma.c | 353 +++++++++++++++++++++++++++++++-----------------
 drivers/dma/virt-dma.h  |  28 +++-
 2 files changed, 257 insertions(+), 124 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

