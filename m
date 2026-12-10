Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912469;
	b=uubzehN4feHvRQmLsEb8B67AxQzWSu2sdM/twWnQOka3sdgC6pNCcW9Mt69ZLpM7hK6y
	 TMf9auDyR5zZ6BThIf0czu8+e5xDhgXNvmzo8fPWG5t+B2E0yIVQ7LFZK9IQIETMRq9la
	 YGtZROJ06B/N81Pn39z0EobCU/nagbTNzAL9QTCNYJs+20HmsLbVJ8EvEqq1kHYmOaYZY
	 K4BMBaadLNuEr28N/4AcGkQ0aBbO4vWYokpJwszRqgVR7TvvAzzu3k1R6j2CSVjhda9RJ
	 JGVOn9ksQ1NDYnrXvxs7Lapnba9yhvHA+oTjxaBnZieZjvXKFBHEGnOcTLI2zkkz0iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JpeveMmo77Wx/HaRBc0U6saTUUzr1Fe9nhyuuZjOb+g=;
	b=PG7BgGcNMHgfKTf9PCr777ULW3WJUj3M3X3WzmsIu7jtARV6E652x1bibwTaT0BiX7ei
	 RdptarkyzqhXjFkEWN3cFYbyxIfR9fSTxHYtXCC/eVdLVePJUaBdYKej83GvNMAAbUnvG
	 PW5UOCQkUphncT9uM6SDSj6bVDzyXn4Cq7EaUH9t5kRqAwqhJqOWh7947pzNG2kfecukE
	 JqSgPeNX57sUk4B6fAoHSfVjrAevhp2d+uL2lLOKm97q7T8nrxybNXuyKgfBoTlvIC1BX
	 4Q04wr6AT0KqtEtBFYPIjY6dZsAoWszGkRg4e6hvhix2Ts4Xbcvxs7ZB1NzyuVISHjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jL6j/q/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF19606A31A;
	Thu, 10 Dec 2026 14:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jL6j/q/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FC41F00A06;
	Thu, 10 Dec 2026 14:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912469;
	bh=JpeveMmo77Wx/HaRBc0U6saTUUzr1Fe9nhyuuZjOb+g=;
	h=From:To:Cc:Subject:Date;
	b=jL6j/q/yItZiT0+xGUvjm8ZvasXg5YKEvO+anCrR71thngkz6VyEdxGliITEQACi9
	 /mHm9+BuPu9rGk/rTTYdGgCFdRvIDn6epcvgvWTawhVAbH8opkQpt6BLXPtuy8WbXW
	 g6mm/H4XpU1MXkSrRhekQjOIQNuCoekyiWStUNfxLZ6wheGwpN393LKFlbv9Lfh8jX
	 Ija6tC+/fVJztSQ0P4pDL56+ZZ8CfNzIuiQDTQJGLkmpl7K2Wn3glBFVmudPNtoS2X
	 neP8yKhcBTATy5amSZq0mroXs41WXmucKzrAuyZ0bXAFZHO+FSVKrHro08ejD9jYra
	 lTFERJS7OgjLg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Pan Chuang <panchuang@vivo.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH v2 0/9] mailbox: Fix Critical and High issues reported by Sashiko
Date: Thu, 10 Dec 2026 14:20:22 +0000
Message-ID: <20261210142101.2525555-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

These issues were reported by Sashiko.

This series addresses nine Critical and High severity reports across
the mailbox drivers, rebased onto mailbox/for-next.  The fixes cover
Qualcomm IPCC phandle refcounting and IRQ domain teardown, TI Message
Manager xlate unsigned bounds and send error reporting, RISC-V SBI MPXY
shmem bounds validation, Broadcom PDC controller/DMA teardown ordering,
Allwinner sun6i-msgbox IRQ/clock teardown and channel shutdown
synchronisation, and ARM MHU doorbell probe initialisation order.

v1 => v2:
 - Drop v1 patch 03/10 (riscv-sbi-mpxy irqsave) which is already fixed
   in Rahul Pathak's series, and adapt patch 3 cleanly with put_cpu()
   balance on error
 - Collect Reviewed-by tags from Konrad Dybcio (patches 1 and 5),
   Chen-Yu Tsai (patch 6), and Sudeep Holla (patch 8)
 - Flush the posted LOCAL_IRQ_EN_REG write via readl() before
   synchronize_irq() in patch 7 (sun6i-msgbox) and drop v1 Reviewed-by
   on that patch following the code change

Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Anup Patel <anup@brainfault.org>
Cc: Beleswar Padhi <b-padhi@ti.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>
Cc: Huang Yiwei <quic_hyiwei@quicinc.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

Lee Jones (9):
  mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
  mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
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

 drivers/mailbox/arm_mhu_db.c          | 19 ++++++++++-----
 drivers/mailbox/bcm-pdc-mailbox.c     |  4 +++-
 drivers/mailbox/qcom-ipcc.c           | 33 +++++++++++++--------------
 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 10 ++++++--
 drivers/mailbox/sun6i-msgbox.c        | 26 +++++++++++++++------
 drivers/mailbox/ti-msgmgr.c           |  8 +++----
 6 files changed, 63 insertions(+), 37 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

