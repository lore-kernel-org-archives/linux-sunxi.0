Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730015;
	b=ui05nl5YFtoAY1OrGVCotYCxYTXinCo6p+4s3zJnsLGhlK35g+P/Po/wk01crVxk5VM/
	 AjOxnDSdr5Nly2TIWiRJfXmdMNUunjCgla+33+XnUwLDatUpBOKnpF+XTh3oF52P3j6te
	 pYKe3iChL9VBwLW7VolBK6Gn0HSjtK9DlxMBLlybIZAMTPdGq7+dHIwKB6SlGR6jaTxCi
	 fAbQzl5RxWGqoQvU25pl8pmMWvRQ7DsZhzb+q9GrG5Fb97amHGOVr3FaJiLZOqwVlV6ZM
	 0IVCkbv/dEGVVtczdajlXbVFnLFUcs5s9hG+/o3S8D89Mwx3sLOWRls+FqGPRjrZ4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
	b=MPOX50Iozz/q8b9p7aJ+jI1r4unpD0H92+kHJ+AzdJlsT97++qD90mixSrHuvxt64FeS
	 kBn6xN9ZwPJkmmWR++0DnzgJaR5TBrdqYD5tFt+ab//iQidGLesOedjOetNtPqeNUJrQm
	 6tCImxxxI+34ujDFWCnlM0zo9fmUXwwWGjsREUb6X+fX7wTwu7bB6766g1BxopcnQzyzs
	 6hKd+qdV2Y+BbIvjXu7G82620PVBShlcMY2wXhOwmt/dxuUK0ozontXBw+RwFVUx6yFHD
	 73/rLSleSwBjUtRH6o6nyG05J7g/X798vH1mjj7NqNSMQH0OAK2RutU9dBtjnmfVIrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUruoFSr;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC858606A332
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 01:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC858606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QUruoFSr
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71c60b5442fso2185535eaf.3
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797730014; x=1798334814; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
        b=QUruoFSryfbS2otVTf1We3pP+/2zRHZWQIMSaxmJQOmaANbe0eEDV10rEDU/2N1ZdW
         Uy3KZ5VscmMfYIRSlc7szmV7wdU7KK0kdim+OMw2NFdCAIyOiO9dl9vCt1IYJ3ktjsjG
         CK7fu/B/IZqDFe6dXvLoOPJCx7rO9nykhG/4Bf5mvKxC/nNiYZA9po6nbWD+YpxltA9b
         Y6adzQ+vWPgLzbwPHdVnZawny3Xd5+JeIWjaL1VWbVVRmnYgPv5edCVZSbmtvMB7NCbc
         qQav0pJ29JFb4ZEt3qDmED58hLbYc1C4A7FQJkQAYfkGhiTBY5EJzflc+/j07ht0c2pv
         0OUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797730014; x=1798334814;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BXFgeY/0RZIgmQGY9DsSPmH8GFHJIBDaFA4S7LTrRFE=;
        b=guHuhVGqbtrbGm/relmklL+UUUXFOLensIIqRhL2xdgCHhaSjpL3O5npqrn0gepHZI
         ZAMuKs+AFfn/fHSaPGVe+DA0CRPD//X0ub8BUzu0joIi+tDBDWiSDjK4quXKslcYfNk/
         uXANxh7ker5V5r0IFpr/rrqewqvWoS/qXQTC8WRMRjJnNfIEAXWlXmiyuE5yBNbq1HiA
         EN7mdgDhCQyQNaKy4i/LotSgblpr+rzMvwUoy+WHACPdBY3ojSlzsuzWMYOHylf36NfF
         NU+v6syUAa47LsDLtCwb/vW1GlNRccHFj/w60X8uYc1ka1soNDlQbVQKT0//p77m5av9
         00sg==
X-Forwarded-Encrypted: i=1; AL+hErGScS/K6uVIjJ+X2SVTDdhbcnCmaDTXdMaMCrx4C9k5UX/5MeUQLHSrsBfcuK0e6dqW+6BhCToTgmTB2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHfTORhHZhwGmryMatsC/TRt5DxEtzye6bjHCsyQ/HxcHMQJvJ3
	JYBBbjS88yuv9iySstYgugHj15bgz6ZLlVdIBKpSpOQk7xrmHGOJzCbN
X-Gm-Gg: AZFdTZdBMu/U6Y2I66p4zcBBqAgXQ/PpZDJ9PCnoHxcx7oScFiBmYumbk8FEMBHgono
	QtG9+qkHL2GSA21+iewOP0SNsH+RcpOtKSYSQRqTXN7YihQeqz6M32mvNPpM239LqHCP3rMFCcc
	FHNzBSvr5jgNQcc78Vbvgfu+QIwxN8cCXiZRz8qfw0hxPLBOZAOBnl4qcZ6S42U4yHisu3t7z4W
	Z8GJxhYg6bUEyoAORzT3m/xR9QpWAEU/M7uaNyjZgUyfTQj9lu9elzl1rDGDmu5ZzgPBXhYnQhR
	wMdmWqDAuOu6AnS4MIWh3qo2GyuNGZOB78UyXSR9/JTt8gMHKQM5fyqTqr20v20Z3BrhruETxp2
	wk8wfpEy4y8nTsDJkvRpwEUWH3vf+AEGyikUQEC8aykyjYvrBpluF6azAZbmU0IrI0GPqx0kpC3
	VIftzx/+5r9Pj7ecBTYLFz33gydJA0jqt9DspsAY+vjcx8gnSsfgf7CjYLvZ/aFetNpRNeeEQAL
	im0hjizNMsWMqwwL9rqZ6FI9npKfhZjKKCLmS6ymHUjJ8NPKtgy3xUxrhMohqwozTHG7+cO9hbd
	24kObs9m6k9upMzMpCgQCXjH5S47G84e8b2UFj86GnAYDZChLwiiCa+OuRJNDJgSDdtMoeKz3H1
	/VfEfba66dJ7wJ6CHDtX+0nJof2NNuuvh+L5Wdh7uTbxUaDGO34Qp1lAH3Hvga0onbMs5EFktEk
	I9NH6O9BYCJK7Jck6me1PJffpsms4f5go9dRl98oOGUZWN8mO1xI1r+JwSWbj+xlrSJQmgdzwj4
	NJTtg9KyElnPFBI1RKtpplzNA==
X-Received: by 2002:a05:6820:209:b0:71a:ead6:faf3 with SMTP id 006d021491bc7-72ebd12d474mr2107671eaf.10.1797730013864;
        Sat, 19 Dec 2026 17:26:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd86sm2632007eaf.3.2026.12.19.17.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:26:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 00/16] dmaengine: sun6i: fix interrupt routing and
 channel lifetime
Date: Sat, 19 Dec 2026 18:26:09 -0700
Message-Id: <20261219-submit-sun6i-dma-lifetime-next-v1-v6-0-46216713522a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRyW6DMBAA0F9BPtfBG2Y59T+qHrAZEzdgUjAoV
 ZR/70AqJUoviYRkDQxvFp/JBKOHiVTJmYyw+MkPAQP9lhC7r0ML1DcYE8GE5kwIOs2m9xGPoD1
 t+pp23kH0PdAAp0gXTjNpJc8KpwrFCTrHEZw/bTU+Pq8xIl9g4wr/ZYzwPWPxeE0jpp6A2qHHU
 lXiWGmMZYYZVzZNYY3kKnOi0Y1yeY19SeakALZS249xBKiSfYzHqUrT1sfdAcYA3W4Y2/Q4m3S
 yfdr5MJ/S64c1J10Ow9ylOBKE1gfY4btknYmsTe/9FIfxZ9vTwrceX1gJPowyzorM6ULZ0r23f
 e27HU646Yu4F+UzokDRlsBya5UyrngU5cuiRBEcry0uGnL9T1Q3kfPsGVGtUytpG5XrGq/sUcx
 uonhOzFDMudFlJktW5+ZevFwuv6E8tcPPAgAA
X-Change-ID: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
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

Patches 1-3 include Chengfeng Ye's IRQ-safe locking fix as reposted by
Nguyen Minh Tien [1], adapt Hongling Zeng's interrupt routing fix [0]
to the configurable bank size and handle a partially populated final
bank.

Patches 4-9 serialize physical channel assignment with interrupts,
termination and shutdown. They retire completed descriptors and stale
interrupts before channel reuse, then keep paused channels off the
pending queue. Patch 10 corrects the hardware pause bit [2] after those
ownership and pause-state changes.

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
Changes in v6:
- Use the same interrupt bank count for dispatch, register dumps and
  shutdown, including controllers with a partially populated bank.
- Skip channels that need no allocator work without dropping the device
  lock. Still release it between channels that need service.
- Apply the pause-bit correction after ownership and paused-channel
  tracking so the intermediate patches remain safe.
- Rebase on the current dmaengine/next tip.
- Collect Frank Li's Reviewed-by tags on patches 7, 14 and 15.
- Link to v5: https://patch.msgid.link/20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com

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
      dmaengine: sun6i: handle the last partial interrupt bank
      dmaengine: sun6i: take the device lock before the virtual channel lock
      dmaengine: sun6i: serialize physical channel ownership
      dmaengine: sun6i: detach completed descriptors before invoking callbacks
      dmaengine: sun6i: serialize allocator shutdown with channel startup
      dmaengine: sun6i: retire interrupt state before reusing physical channels
      dmaengine: sun6i: track paused virtual channels
      dmaengine: sun6i: use the channel pause enable bit
      dmaengine: virt-dma: share the DMAengine synchronization callback
      dmaengine: sun6i: synchronize callbacks before releasing channel resources
      dmaengine: sun6i: keep cyclic state with the prepared descriptor
      dmaengine: sun6i: bound allocator locking to one physical channel
      dmaengine: sun6i: report paused transfers and fix initial residue
      dmaengine: sun6i: keep transfer status queries local to the channel

 drivers/dma/sun6i-dma.c | 335 +++++++++++++++++++++++++++++-------------------
 drivers/dma/virt-dma.h  |  15 +++
 2 files changed, 219 insertions(+), 131 deletions(-)
---
base-commit: f09bbc0b0bf9dd8cb3145f2d6d4f7a26130f32e0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
change-id: 20261022-submit-sun6i-dma-lifetime-next-v1-53c3158f4841

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

