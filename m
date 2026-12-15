Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375353;
	b=wtRN1p1KX1HStF8nasGAMwacR3+NHOIyGO9/wAObEFQCyVstMOzCXvJx/aALI6YY8xyE
	 nVMJhO1IlVWXThtaEZGSe7eWpQzXQvXAXob1oCWVB+JWkYWyf8REQIYK9ZhaBTCMR6pwK
	 PomkYQG6qCvxg8A97O/u+ifFN44KlzInkwYAgPl5o1NUF0YG3LxHon8Un6LbxOulfdLHr
	 8d+aVydpkjpdVusjPJaSafiOhC5r2VaQ2h/nXsVH02snKNudW3/0HBO/r+vBV7fbGXzGw
	 JFQX2MX8m2a7zf2N8S2Q1xFlKo+UfqwHVEUMArQLIvIGmStmQT9cyHjpPzsz6XHEf2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
	b=4M84LDRbJcQlIcHbA+8FZY0tVuV/5h2Wrw2sjCRC6dqfFW5gF55FiOEvDLoWfRuj4uEW
	 xMIrzurOm1G/hewuWoTaUWRurBlx7azp/QNQjKhBeUqMzZFjolkh+kjGuvmanq4va8Dbl
	 ydL0T/8fHy7uW1877stx7mZ58jo8TFRiiaBIYhdLvqVzHf6UiFesf/WWNKQ7G75fsxODh
	 KgXsS25uE/b7dHTNHb/te4I5gOOAOxqvtcHYZQ5cfF6hjtPmGeILjpCMh9xY281EvF1QE
	 buPNws9Wq3xmWX9wjUIjwwcsgYrgjM7YG0P2kIRz7bBvHn2Lvt8pTATTdqOBYs+mMkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF8ast+0;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB28606A326
	for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 22:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB28606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AF8ast+0
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57297329b3eso790855b6e.0
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 14:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797375350; x=1797980150; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=AF8ast+0Q+AP4iZ0amTYcPdpuFqYwDERzpF9XmmEV4ddxISOyrXI343WMhOG8JU7W9
         Wtms6VdsRtSXHgr2eS0tCQSJNtZAOoNzx1FhNpVdhH9ptzmIjEsJZi7WOry6NdYEYRkI
         obJP2VXO0LgVzpQ9pdHthdo+TAOrj3xtyWu8CbNGKOfQmsE7t8ak1A38afNozN0gX2oO
         CspAdDVO5m/lysJXK3c51XzCd8umbr9uFwmuYqZV4Fec6W0pUOkKbC483H22f30udnwj
         QKljRTulF19OQ/m8yCpd1tScRytE2P1PQkzT+WVmMtxXlWF95K50RO6UnZ+ivSDxU2vb
         dwyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375350; x=1797980150;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5DsPJa1Rvk5MI5vTADMuznCu8ghRj6RdQWtEPG+baas=;
        b=e3eWgwjpzC10TyAB+Ev/KuUXfNRjdtZDBH6o5/Da7FJboEtW7yWEytRBGx9f5ixa/i
         sin07xzQoOHR9E8JIRHBdA9WFLwWpzepl9Gi+Mack9Ugc4hb6hS7XS+rlxQ8VRRr9J8T
         VgeysuDBWoy3JAKlmJo+p+W5PGeBUBzbZDd5hkMVnNIaZ+OheP+2e4hdZyiR/cpwTSjn
         xQFXVNfCai5CyByTGz4X+v6SvlzoT1QBeduOWIJOI7ggThZQE31hWWL/fEt8H2E7B7Bt
         z1nc4zKDLl9x3ZmoP7oNmd6gj6yT4i4w7TiyAbjKLVSBsCk+d3c4iMFHVnszZosobarM
         w2IA==
X-Forwarded-Encrypted: i=1; AL+hErE4vpbcQ8DuqvFeJEAZ4inj+LzxWNK+D0YpIYZzG6LPxGBApbx6OQXO0ORfwoJcwwPfzS7ui1cIs81E3Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHzpB0QwIciCvI6Bo1GOlRdTALRHxLxiwSOljn75zV010Jn4Hqi
	PGOgjGt9ADlDT2dkTZeMNmpSGrv3V8+1f3VlZPzIc4it/lXjRjpgsPtJ
X-Gm-Gg: AZFdTZfYmaleOWIrz8UeC+xL8uFcLKygoUSxqqLidB+Xwin90OCTG3VEdppz9p96Os+
	XiBwEcOaKWifPhgpdNmaaYqGjL+yo263DAg9RCWTzgFwZUfL7mGohveTC3zHaT4MVm3yJvDU8jM
	wNz31hdHCEC3W4UhCGOO7rifGorW16Av9pZi9O2TtjBkNL4DQs9VMz8gxC1PHRL3lOsL3U1JN7G
	UTpj77jnnzioDlLYJ1qU5WEcO9KPqfJCKfAfN+XMhcUTqIBEXtVXbw2K8VDonSnceoiXkQakoNT
	UAK7NkTCD3fp+3/gcBi5KZFE3nkFFRjKYXoP/BWR6v3ejrz82Dh2rIOCHD29Iq9IkH1bqQPtY8x
	UFRLgcBKGL1tzt5h0KfzIXF01ocsKrnuJYf0T3Uq1PlpX9xDkWXtDrSnJq5IqLgWwJz1MGOXazK
	5OxZJuutyxX6aYGNNphBPecwBc5eup2znwYaiexEwsxQ479njMznp8JS9frDw5Gg4bF8YuwPv9a
	h1Sbl9tEMElFefs8G3dA2g3JhEJRuhIT2lvrtiqBgjt71jyWdwcwDsE4ErHPn4RrhbSJmLmXByU
	OZKIMwjCq051BxVFwhvN3uiCLuUnXNUkWDEBEdrsIka9hqpUCL1Eik9PRjLXLCfPJctnTORoulq
	N5NSRAEGm0zV+wgKZ1JDtHuIJfVunenJN+IgKffNBCr3BFM9bo6Uc5dCvGzerKffchOCiv/sjMn
	gFwddJ0w9TO1NqMwCxglV/KwFGBj/ZQmSiflLo0h/vqMuNUoNKOo/EpuY/67rXlF1XsVVAkSGVZ
	O2PSw==
X-Received: by 2002:a05:6808:150a:b0:4c4:c7cc:f8ee with SMTP id 5614622812f47-5824257400dmr258752b6e.13.1797375349717;
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e8e067sm2411302b6e.11.2026.12.15.14.55.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:55:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Tue, 15 Dec 2026 15:55:39 -0700
Message-Id: <20261215-submit-sun4i-dma-callback-lifetime-v1-v4-0-e71a5e5a8994@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOz4qDMBAG8FeRnDtL/pioe+p7lB6SOKmzNboYK
 y3Fd9/YvcieujAwfDD8vnmyhBNhYp/Fk024UKJxyKE8FMx3drggUJszk1waIbiCdHOR5ryGkqC
 NFrzte2f9FXoKOFNEWAQ4IxrJDXeVCSxb3xMGur96TuffnKEv9POGbxcdpXmcHq9HFrHd/bczj
 4DSa8uNVoKX4XiJlvoPP0a2dS5ypwr9riqBQ3BVK3VdcRnqv6raq827qsqqapS2GHTdumavruv
 6A9eknpyYAQAA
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

 drivers/dma/sun4i-dma.c | 241 +++++++++++++++++++++++++-----------------------
 drivers/dma/virt-dma.h  |  28 +++++-
 2 files changed, 153 insertions(+), 116 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

