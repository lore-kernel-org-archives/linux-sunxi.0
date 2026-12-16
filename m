Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379410;
	b=Tkf+/igPJw7rsJYPZUVsmoDhG10c1PQQkOns/B/NNULYFyqg/7SpZ7DVdA8hAAbsgubi
	 RdURhkqIvaKd2aXrRlIpUxFlo1M9dxudyGp/CXiOtL8TNSVk8w9OIiyKMtTjOJBfT1RO7
	 XeRoqfd+oX65NSZgmcaVztE9tCIS7afAWtqhNogp90HoCwjPAT2FFclF/VMyr7QGqpbYW
	 pXLDrgt70k3Rpv+EY+92QFd81bWAukK5vsWFHgzEyCVKd1cRZu+Lokn0rxYh8kIBGq21a
	 7uj/4KgvhMt37gGRMOxV1sBzjLvQEIlt4S97pOJi0b0Dd2wXA2j7bNzcnQfbQfruVCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
	b=NWNAs3xZeTc3Y6nswKmEvekiSDp2zZ5cZRtTEmCB8bA3puU+LSri03a8zcLcFNa19kjC
	 /XlMrsgvdtQwmNESiEzE4pSWMljvWD3VDNmQ/imIzmSUGwNvaPyPw3eNWp5q/qbDA81kO
	 UvclyNQNqVOXjUhtkKf+S/acVQg9ViHuDF2jvAbKMIK4SaVZzW5jabvQmgmm+jz5W1mqk
	 9Owa8V/lHl4bpJRVGqKzsI0lrf6HISBbZZR3Nn5o0jlEBiERCyHlCu/MvO7TYoGY3NitM
	 aMsCno/THDef/iRRmaqgZSNFNLP9d4Pubo5DlwIup+fPIjrCAmHjgNWRXpeQ5V26iQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWUuT8IW;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3009606A31F
	for <linux-sunxi@lists.linux.dev>; Wed, 16 Dec 2026 00:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3009606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kWUuT8IW
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71dcdd1b8f7so790880eaf.1
        for <linux-sunxi@lists.linux.dev>; Tue, 15 Dec 2026 16:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379409; x=1797984209; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
        b=kWUuT8IWVbq++uj1vcOaQqVl1TO0nhKGoKIwBeiywDbxpupQaOY8ELFcdyT6SwCUqC
         IZ0h5o5vt21TueR+nR3DlQ1lRBx+SUJt+/5KKKxmlK0qp1xtbiPpxEVsTDGClsW0e8VQ
         5r0LHUGMZPSD4uCpuXxCsNUi3OWGYq80ZqlPb12lVlR1uUNmYxe8R9wOTC/wvBpnPPpP
         glFFTIvCqTm3RkwjDDR58P8zw/TdYJkA2TT+3XcEL8qUlRUnBUSnrp+gf6hIMaABqgQi
         yOB26TaKgxVeIhTreFElFS2s/Wi6898PjtbpK26iKCuM6cq2YiWOsJCJjNknxH1XBZ3o
         Plag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379409; x=1797984209;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pZ6U93/EmCej/6Z3cA4idgBuCllsIhzPEZWRmjWyG6Q=;
        b=IQmjWIyxXMES42Srlfz2YNo90Z3UbRPllY3/E7ekAHRwBYgbecJN4U91CaAUp7qzQC
         f/HOlb9Gr0IQRR/3XPxXR/Y54wnt7c1SSBIFNYso9s0V1nk9hPqyFMF/K+kPCP7zAXFp
         QjP071xZIX3xhpNiAM2TUs4UZQTYmkCJNAH/0EveQeHJFE0XsxKOtWJpJ70Qzi11Z4HP
         gmtPEqCg35s99RjzUdEdRYP9l9OwB1oaeZExOlFdUA9xbF0ujAO/jd7DR+2kWEehJbcP
         M0Ba0kiwdWnRSB7caYdKrvHG/DrG6TfGpJNDIfSs/9FKq4ROCrY+JDZhyja3l4/a5j4D
         vPfg==
X-Forwarded-Encrypted: i=1; AL+hErGEj/SAkLNwUsEb5tjFtElihR9DLo1E+fE1cnOL76NaTAUR1gz/NOT/PeZ6+ALwWT+kCMvLzyKlT2baYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHy80EgI/e4hKmxe4shX0Nker4pXqveg6wBpdlC6iKkMtnnn6ga
	LORbgngoXyyk0fJ4O4kKyJ1LzZRkvkK6JbzQG/HrZYPhICekbkSJriu6
X-Gm-Gg: AZFdTZeAghonEvpJV4XTdTyPQnih3noivibKomaD9t+VbcZC0nWB/MSC7QfsgfJFtyj
	okos+XcPzm1i6iAGdvDaq7tfiLYZzTjPx0vrq5SP+MO5T9G/RrIKR7UThQTthk7L3Fad0WROt7q
	Sd6T+ZtKIV+R7dB3uxI44eilQ4McqyWpXIGUkzLrlacxtnsH4Rzi0bDWNz8oohTMpw4bwED+GVm
	DqqZ4dJNujmPTrlL9YayKw8NJSFX7StE9VpvzL2LHu8DrkgIqjR4JNI7Hvgb07nh75r0NIvZL7w
	6+kKI1bu+cSZR7A2y4g2O42zpTcRhzolUktCq8XE2ZNVmKXrqlaq5iJxusfO6B7F6mBLEAp2pto
	OuUu0ZJkVj7khjvx4B0C+bnIr3Umsj5DK4HxstJkLuXxdTL9fP4v4KU4ZeSCCupQ9YiWA78nH2X
	gYKIOAP3PMdLl5DhXKHuyxKeKgpxSIZrAgYIee03TeP8/aQcMG6gOHCt1PrhE7DD+idsOb0/54F
	hR6blx60vUVMMf0hs3rxc/pSRvRuTkB//7WZMyn2dBIrUShFcOyEF0LEaLfISBklpnF9nGgroaz
	Ta7avrlUmJK7+t0jzcbkx9tqpw4bj1HW0HBxbhW+x8uGsmCHxLiueMse1T1AbCDgDo/uB3yXz2J
	0Y0avBDsrPkzzwANUJkg/vI4vY6oLcJLxEs1EgjnubYT0yuyOpBcQCCgT/hFprdOyzK76XxVy6B
	DZiwTCR1y6jyJ6dlbFqe2S3Szjhnzo901u9O2vtOoBxMvgyZWCi5MNhbMXXQkI3JdsdbQ8qECEP
	Zc=
X-Received: by 2002:a05:6820:4d02:b0:71b:7d6f:d3ff with SMTP id 006d021491bc7-71fd9400daemr369365eaf.0.1797379408662;
        Tue, 15 Dec 2026 16:03:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 00/16] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Date: Tue, 15 Dec 2026 17:02:59 -0700
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XQ226EIBAG4FcxXBeRg3i46ns0vUAcXLqKW0Czz
 Wbfveg26elmNzEhA+M3/FxQAG8hoDa7IA+rDXZ2qSifMqQPyg2AbZ9qxAomacEYDks32ZgWJy3
 uJ4VHayDaCbCDc8QrxSXXnJa1EbWgKDknD8ae9xkvr7c6IW+g4wZ/dXh4X9LweGtDnQqA9TylU
 W2mVF0ZrWjTMc561VCuwRgpG133VAmqGOgKVLVR+4/RA7TZIcZTaAkZbMyP4B2M+ewHclo6EvR
 ERuuWM7kdbD1kPc7LSFIkcIN1kKe9bMuEtksfbIiz/9jfaaX7HR94kvQVuKBFXRpZC92Y52FSd
 sxTwl1f2U+R3yOyJOoGikprITpT/xX5wyJPIhiqdFd0UMl/ovgWKS3vEcWWWnDdi0oqUf5Kfb1
 ePwEDZSlUfQIAAA==
X-Change-ID: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Chengfeng Ye <dg573847474@gmail.com>, stable@vger.kernel.org, 
 Frank Li <Frank.Li@nxp.com>, Sashiko <sashiko-bot@kernel.org>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Amelie Delaunay <amelie.delaunay@foss.st.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>
X-Mailer: b4 0.17-dev

This series fixes lost and misrouted DMA completions on Allwinner SoCs
and races when pausing, stopping or reusing a DMA channel. For example,
the H3 can miss completions on channels 8-11, and the A733 can report
every completion on channel 0.

Patches 1-4 include Chengfeng Ye's IRQ-safe locking fix as reposted by
Nguyen Minh Tien [1], correct the hardware pause bit [2], adapt Hongling
Zeng's interrupt routing fix [0] to the configurable bank size and handle
a partially populated final bank.

Patches 5-10 serialize physical channel assignment with interrupts,
termination and shutdown. They retire completed descriptors and stale
interrupts before channel reuse and keep paused channels off the pending
queue.

Patches 11-13 add the shared virt-dma synchronization callback from [3],
use it to drain callbacks before releasing channel resources, and keep
cyclic mode with the descriptor that owns it.

Patches 14-16 limit how long the allocator holds the controller lock,
report paused transfers with the correct initial residue for finite
transfers and keep status queries local to the channel.

[0] https://lore.kernel.org/r/20260706064123.66035-1-zenghongling@kylinos.cn
[1] https://lore.kernel.org/r/20260926171049.841335-1-tien.nguyenminh@embeddedlinux.blog
[2] https://lore.kernel.org/r/20261021-submit-sun6i-dma-pause-bit-v1-v1-1-38d286b69dab@gmail.com
[3] https://lore.kernel.org/r/20261027-submit-mtk-uart-dma-synchronize-v1-v3-1-aad7a6b3c62e@gmail.com

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v5:
- Rebase on dmaengine/next at aa87fca19b23 and include all three
  prerequisites so the series applies directly to that tree.
- Include just the virt-dma helper from [3] before its sun6i user.
- Serialize shutdown with channel starts and allocator scheduling.
- Limit allocator locking to one physical channel at a time and avoid
  scheduling the allocator for cyclic period interrupts.
- Report DMA_PAUSED together with the initial residue fix so that 8250
  cannot mistake an unfetched RX buffer for a full one. Account for
  submitted work before issue and use the channel lock for status
  queries.
- Collect review tags on the included prerequisites and the pause tracking
  patch, and put the submitter sign-off after the review tags.
- Link to v4: https://patch.msgid.link/20261115-submit-sun6i-dma-lifetime-next-v1-v4-0-043cd476a45f@gmail.com

Changes in v4:
- Explain that reading the pause register flushes the MMIO request
  before returning to the client, following Frank's review.
- Collect Frank's Reviewed-by tags on the interrupt-bank, lock-ordering,
  ownership, completion, interrupt-retirement, synchronization and
  cyclic-mode patches.
- Rebase onto current DMAengine next, retaining the upstream residue
  snapshot and NULL-descriptor fixes.
- Use the standalone shared virt-dma helper from MediaTek synchronization
  v3 as a prerequisite.
- Link to v3: https://patch.msgid.link/20261023-submit-sun6i-dma-lifetime-next-v1-v3-0-ef1acb0be768@gmail.com

Changes in v3:
- Split the ownership patch into four commits covering lock ordering,
  physical-channel locking, completed-descriptor retirement and interrupt
  cleanup, following Frank Li's review.
- Document why virt-dma still takes vc.lock independently of sdev->lock.
- Check pending interrupt status first in the per-bank loop condition.
- Link to v2: https://lore.kernel.org/r/20261023-submit-sun6i-dma-lifetime-next-v1-v2-0-c9e07cc44bf8@gmail.com

Changes in v2:
- Clear the active descriptor pointer before handing finite completion to
  virt-dma, replacing the completed-descriptor pointer.
- Release completed physical channels while their virtual channels remain
  paused, and clear the hardware pause request before reassignment.
- Keep the ownership changes in patch 3 and the pause policy in patch 4.
- Link to v1: https://lore.kernel.org/r/20261022-submit-sun6i-dma-lifetime-next-v1-v1-0-01085f684c9f@gmail.com

---
Chengfeng Ye (1):
      dmaengine: sun6i: Fix potential deadlock on &sdev->lock

Hongling Zeng (1):
      dmaengine: sun6i: fix physical channel index in interrupt handler

James Hilliard (14):
      dmaengine: sun6i: use the channel pause enable bit
      dmaengine: sun6i: handle the last partial interrupt bank
      dmaengine: sun6i: take the device lock before the virtual channel lock
      dmaengine: sun6i: serialize physical channel ownership
      dmaengine: sun6i: detach completed descriptors before invoking callbacks
      dmaengine: sun6i: serialize allocator shutdown with channel startup
      dmaengine: sun6i: retire interrupt state before reusing physical channels
      dmaengine: sun6i: track paused virtual channels
      dmaengine: virt-dma: share the DMAengine synchronization callback
      dmaengine: sun6i: synchronize callbacks before releasing channel resources
      dmaengine: sun6i: keep cyclic state with the prepared descriptor
      dmaengine: sun6i: bound allocator locking to one physical channel
      dmaengine: sun6i: report paused transfers and fix initial residue
      dmaengine: sun6i: keep transfer status queries local to the channel

 drivers/dma/sun6i-dma.c | 317 ++++++++++++++++++++++++++++--------------------
 drivers/dma/virt-dma.h  |  15 +++
 2 files changed, 201 insertions(+), 131 deletions(-)
---
base-commit: aa87fca19b232da913ceff669c8d1a41a2ec7ea7
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
change-id: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

