Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491688;
	b=UmBArLxONLe9hlHqmK4keeCdm/PRYcEcqawiwnfwQSGKSlqt41GDTV8N9emmrbcv+2U3
	 LSvBZRsvt9bRYEGJrUcvEq56kUpRC8zJZ+FrnI0k/D2dsbNCJ9BJsTkiIwDi3jG3n4A8W
	 aankpzHY8yBhTPS8/WXdjzW9Hfx0b0IfkwlOX14cI01SU+6kGm94UesW/22JNIwHC8BKW
	 z1i+OfUAcbrg6hPzQZ6KbvZ5xIXlCokwrss/xnADkXHACs6GA7K3wIfHnsddEon4n9J0k
	 vdWKfYip8Pap222EC8gA/TbJXjAfZqBn7BSsTTC276wf7tN2p37oiyf1oTKNpRka7ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
	b=o/Sv3mBzPCyoFP03+9nfzlkX0i7SOuioz6wjEXB12dwTogu7GhCbGNEV5mUHcZ94qL00
	 5xsFPj3MgdUW9eJDKcFhd/btdxu73jt6JGMXl6NMExzx2ytO08qX4tljLz5qXKixV2fB0
	 whY1LtwTwI++AG4u14poqEcIwmZMVyknbMWDn4Hdfwt/BH24532prVw68SyBVYW1uYTIB
	 Xad/0bWOwyW0ITPvx0YKjoRTciXZflN8jqK3wvI9+Vm0LpJB4o8mXBNFmDqCphC1+sRk+
	 LPuVXhDr4Pb8BDiLP+FyU5VJ7Wn/bkEjaNFqR43Fm2NY2kcyTtDbSuHZsLu3A5RGsrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2jzdSqg;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828EE606A31F
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 828EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q2jzdSqg
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71e022635e7so2851237eaf.2
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491686; x=1799096486; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=q2jzdSqgEWwbR9Au0fHC34o0YvdjajOAA/2o4XrdSKd40l1EmWrQxcIBj2g4ka7ZE8
         35eCT70lrutHmzvQVD0mWxmDcADtx0CVwLjoaHtFrSsOEqhaO1zMb0gsbD1QIOZnS5Um
         +igcQxMt3HU//OF+pRBXR0iiQx+tH7FQj+dCoX6UkEzID7VjEG9CIAQYeET+0gtoCJiW
         qTfnuQ5k1EjgJImbuCyn4vwgpdw6DhmccARepjt/ldw7iCQYoZO4VEPxkfJdMQExavGG
         2liYUJStVrh6mVx7ytXh0++WZI+AH1pSh+nlXnRSTf2J1C0hgDL0xJdEr6akkelohTZE
         Bu7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491686; x=1799096486;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OtSS8/QQGiN8MC+D5LAE+MJ7YdSbPY/tolophoGQzBg=;
        b=EgpTLzOVfYCkBgr+hXqLWgTtLr+J9azq4F/cTckhp8J72EqDbnz13k2hyx+I+oyZVd
         Psi4FhkIsrvWEjfZ8oi5z+k82nDr+sGwqJ5Iarjzn9Y/iCcig/Tqz7vZN4YOVwIxprd6
         P13wozgc9BWM4WGpBJeJFAZg7G7loQZGBg31Z73kumvheKS859S5reaWd9ZdGiUrApbe
         50+xdoxRim6rYIaDziYanzn+b9JxePsQEEKYywr6Qqo4zd3rrjRo4mRtc+EtZyMnGSRo
         OHdkNQOWGz0MC6VoOd2aSjQpQZkMmsW74m/XSqTBMbGNPBWamrE9vC19M4dFfchTiHU4
         L7oA==
X-Forwarded-Encrypted: i=1; AL+hErHRo8JU/oTIkFXng8qSs7059Q8nPB3IPWwrfXSJUrIV1AxEikLbLtyCiKyUdJDej9OQG3yuOlB8SqcYxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEwiQ+1rxAhaEXJeLDsR5zonYduUylCXB78I5lppJQChuHEVGNq
	JeDgds5JTmHkI4thNazW2zHRJr6qtNlKN+3vrSn3DoufElDNUHg7KW7J
X-Gm-Gg: AZFdTZfzYV08FUFRD1GvHmZVRnUZxO49S0sP95Dw7FcJxhgzZdMbdEbxRKfLvt6UlAS
	XxhwOzORrVmfKTEpM3tz3q53HBMhK93H6jzP1Q8yUyAJR5TOgEGTSILg6SVwxvKFgFdedqoRIv9
	AFEOJ6/hedhdpbRVG0ISVu0e8duI9rtrp7xGY491y12I2cG1R1ovwglcLOyrC18w8CPHIesL4w5
	wjLlgzQstCcclLT54Q90iOX52yZYSdXu1fHgsqesx/aeRrJRXhBWzsx+3Hw0MtoKQqlk7mHA+Uv
	81WygYpguCDdmUy6M5Y3/DX+vOQwrofhKoSRalavOBP+/Jby6sZs5Vz/LnwAyMK85CihHutBvro
	eIbWQ6y78Sdxj3h/q6bXuXDax6YbOgG8tah+3H4nCM43vP2OIn3y8e8XG0CWBxbBE8m/m2R/UgC
	9W0UCgwpf3pso7F0xf6ORw1WQTRCFlwb3rlXzot/HiLnkNpbDrz3pxODOQ0Iw2B7fBA59qEhXN7
	D4O6llHlkyX4/pmPGJ7RmA+HRFna2L6PnIibtWCyeIigcODXys8Tm+smQqPdVPg5oomx+iv7r6Q
	5eIc4IsV+V6S+IVYkANb/mu/1wJ0jvRFBMy181o4dYqfcXUH2/vNmEBmELOnXaUaoSs4eA8lsBE
	kCZwyFpaHxzObR8xkti7PXQ4jeS0N5i9JKR0ra0I11o5/u4rX1NfEgjwL1LjAwHdnbPRBsuelyD
	zwY5+E/751G9dis0/IoQkGq7yT7pNrM5UwHfA7UOwZ+Hn8TGAzTyS++b1Ze2vaU0goeYsTZCv3I
	bHP
X-Received: by 2002:a05:6820:809:b0:71b:bfdc:456e with SMTP id 006d021491bc7-73ac8738cf9mr15792112eaf.85.1798491686350;
        Mon, 28 Dec 2026 13:01:26 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm18888364eaf.8.2026.12.28.13.01.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:01:25 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/8] dmaengine: sun4i: fix callback lifetime and IRQ
 ownership
Date: Mon, 28 Dec 2026 14:00:56 -0700
Message-Id: <20261228-submit-sun4i-dma-callback-lifetime-v1-v6-0-1d58e487b30a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOzUrEMBQF4FcZsjaS/zSz8j3ERX5uZq42rbS1K
 EPf3XRcWLuqEAgHLt85NzLCgDCS8+lGBphxxL6rwTycSLz67gIUU81EMGE4Z5KOH6HgVL9OIU3
 F0+jbNvj4RlvMMGEBOnMaDHeCGRasyaRa7wNk/Lz3PL/85Aq9QpxWfL244jj1w9d9yMzXu/921
 sepitozoyVnKj9disf2MfaFrJ2z2KhcH1UFZTQHm4RuLBO52atyq7qjqqyqdFJ7yLpJwe1V9au
 K41tVVcFyr0H7xjm1V/VWPbxVV9VmY5NzRij2Z+uyLN/Afb7jRAIAAA==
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

 drivers/dma/sun4i-dma.c | 274 ++++++++++++++++++++++++++++--------------------
 drivers/dma/virt-dma.h  |  30 +++++-
 2 files changed, 187 insertions(+), 117 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git fixes
change-id: 20261103-submit-sun4i-dma-callback-lifetime-v1-b6192060b76f

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

