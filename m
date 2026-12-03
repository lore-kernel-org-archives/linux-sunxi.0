Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286497;
	b=K0NnbQPcJ/CrfYtAlG8RI5k/QLMFgVI9i28pWdYzvC/g534l1igAnxyZVY+UQl9LNKb6
	 bJ4rEe7gDuPbpDr6vlWq+MPdxgzPHf5QwFL1+ilTkmbgzu1LLWocWZZNs1KYs10ra0Tj1
	 OzsVERiMNDY5Nl4BXIC5omTLe/gqW8wTpaYUkPXkdyfK6XJBxtgsxljXMIanACrh7ZK4L
	 +UtzqzhdSkqWVHF6CMdsZ5lOxfVsmsZ8xE0wYsrceTdcd4aFPIYCt7MM6/heKGNUy/TMV
	 AuHuQjwkTDT8SCOZpxSAdbL7JaHAWXln/MmCeYcHMrxiABNXP04k569aB//TmlSZfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286497;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DatgsA5EaljqCHgQ8FUsfDTcoR9lmkFvMQNAARs26vk=;
	b=YQK+FFqePXYvnQYCTa9Abh7FIzD/BIZAgNVQ6r6xqq1rKBIC5jHTZWJzoo7OmndodEMC
	 WgdSwlyOyiksOenBJ6rZLC6rpkkijaJF8wy+DaM9WyRevZXWV4cd9xZtagII75MXLUm1/
	 HThLYDeraSi/QmwFTw0pXF3lgsQ/MvOJMUwW8Cf05Z3v7XKZz2tCUbGZtvud1yfGCk8b7
	 TWk4DB24qQrYyhNihbQddYQoVy89YigTPEUUIv1n6z/RbLm5J1Y8rqKDoGcXR2BZKYhpK
	 XhE4aTpwVjhGiHhIWxvbsHi+WafVrQhOFwhcyTgWHr0Og+7v6TkTJ0DV8jEE9dXuB7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYMd2cS0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D3A606A322;
	Thu,  3 Dec 2026 08:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYMd2cS0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE10F1F00893;
	Thu,  3 Dec 2026 08:28:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286496;
	bh=DatgsA5EaljqCHgQ8FUsfDTcoR9lmkFvMQNAARs26vk=;
	h=From:To:Cc:Subject:Date;
	b=CYMd2cS0fWX0IROdi1r84i7pudQwLrwEohGYxt3ywZOJIEbgY62spWTIvFpW14Prb
	 c3QefLge/O294mbkL43rkmTovYvgi9Z9QAVd2KDf5U/dt1o031JoQINGYP7AAWnwK0
	 yCXNJfgyWrC//MPopuix4im0ZC7pdrrDlo3mkEgG2Yd1OC5CdzjFqweSU6VNJTLRFT
	 axISEpgZylUI5/FB8KV3R30JSr5u6KsXMJT2GWHWo+7yKhTgFq5IESsnDSxLmeQwAE
	 urSqGeOTPbILPuUaEatpbLXLDvYLtCXklPQpvgy/6PnXk0VddWEfL3zpZiDaP44mcp
	 k7ROB7N53piUA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Anup Patel <apatel@ventanamicro.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Pan Chuang <panchuang@vivo.com>,
	Paul Walmsley <pjw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 00/10] mailbox: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 08:28:00 +0000
Message-ID: <cover.1796286447.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series fixes 10 Critical and High issues across mailbox controller
drivers (qcom-ipcc, ti-msgmgr, riscv-sbi-mpxy, bcm-pdc, sun6i-msgbox,
and arm_mhu_db), covering uninitialised phandle puts, signed index and
shmem out-of-bounds accesses, per-CPU hardirq races, DMA pool and IRQ
domain teardown use-after-frees, IRQ/clock/shutdown synchronisation
races, premature controller registration, and silent queue-error
returns.

These issues were reported by Sashiko.

Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Anup Patel <apatel@ventanamicro.com>
Cc: Beleswar Padhi <b-padhi@ti.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>
Cc: Huang Yiwei <quic_hyiwei@quicinc.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Kumar Gutta <vnkgutta@codeaurora.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: linux-sunxi@lists.linux.dev
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Nishanth Menon <nm@ti.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Pan Chuang <panchuang@vivo.com>
Cc: Paul Walmsley <pjw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Raghavendra Rao Ananta <rananta@codeaurora.org>
Cc: Rahul Pathak <rahul@summations.net>
Cc: Rob Rice <rob.rice@broadcom.com>
Cc: Samuel Holland <samuel@sholland.org>
Cc: Sudeep Holla <sudeep.holla@kernel.org>
Cc: Thierry Reding <treding@nvidia.com>

Lee Jones (10):
  mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
  mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
  mailbox: riscv-sbi-mpxy: Protect per-CPU shmem access with irqsave
  mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
  mailbox: bcm-pdc: Unregister mailbox controller before destroying DMA
    pools
  mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR
    use-after-free
  mailbox: sun6i-msgbox: Free IRQ before disabling clock on teardown
  mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
  mailbox: arm_mhu_db: Initialise channel registers before controller
    registration
  mailbox: ti-msgmgr: Return -EIO on queue error in
    ti_msgmgr_send_data()

 drivers/mailbox/arm_mhu_db.c          |  19 ++--
 drivers/mailbox/bcm-pdc-mailbox.c     |   4 +-
 drivers/mailbox/qcom-ipcc.c           |  33 ++++---
 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 121 ++++++++++++++------------
 drivers/mailbox/sun6i-msgbox.c        |  25 ++++--
 drivers/mailbox/ti-msgmgr.c           |   8 +-
 6 files changed, 118 insertions(+), 92 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

