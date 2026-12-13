Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177769;
	b=DhXiTBCnHkHqm2vsQOsB0g33GpRhuh5V3OYKhOm9XTx5ykktWIizoQqqZqyI05L0DJe2
	 WRV/vnq++T9hqX3Vdc6ukT0WQ73ZOFlMsEbukHf8l7D+W/tbE/n9KVyWIPl6sx0lAb8MM
	 O/lU5o0MSDYBjA1EnfcSLBjh7+2jZapnvWTnTLu2h371gxXzc2Wj7K65e2Ccx6rlq4TZL
	 O1+yf3eiInHe8DEhnavZvdOwI+QoNFNHeUdC3cFPHIQLiYrIAwd9T+/6ZPQ369OaA2GTs
	 HZIx7i5Ee+t6IjhiUhH8WbdM7hfn1HEkHZg+/WEAYzbVu+oRkdszAhkFmx2dCq/GVAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gfATR3MqLu7ZXh8bt3WYd1lAQ2v2uHard7lDZiToz/4=;
	b=x1xJPdcYQwwNThCVfY4q8CRrI3r+i/t+IE0pFbR61nFWl6M3fddNjwWOvfBNkRvqeGdP
	 IUDClYKV4lLwamr+dBK5qhCQF/be0AJT1SJDGhpxIwypatVgmp/PzpzMRKNb/YJtPBUl0
	 cGYgcQbaoeFuw98YLYYS7RG0FG8b601XpoNZEPfYpmqGVyrNDDa91OXTybyIPvblpMqie
	 jjiiiS0WkZn9w4R1H8FpYY12tEifkO17P/vCbCyly2AQZkGOA2f9IKJbWk2D/+ZRoVeZU
	 VYTneJHtvSRTYeqNGyQUvblzhUUNyyymM/AITIOtn2KZ/AmCUKGHP/N/RQM54+LE1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hr2bifXC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050FD606A327;
	Sun, 13 Dec 2026 16:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hr2bifXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827511F01562;
	Sun, 13 Dec 2026 16:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177768;
	bh=gfATR3MqLu7ZXh8bt3WYd1lAQ2v2uHard7lDZiToz/4=;
	h=From:To:Cc:Subject:Date;
	b=hr2bifXCyLIlHqcvmBi8/1G+zKu6b2/f+1lL4T5vgDvfguWAibj8POduMj68FgxaO
	 k3hazK/U04mNSXks5yrVtzM15i33pIxCKi1mJ7A12O/xLzgvH1xcJ7q9Zi3Vg9bNGc
	 1/IXICmg9lIps9lv/9YbxJA2Sjsbufi5Jobv0tCti5uOfeweYPrH6cchPM2A0eszTX
	 wxHyr08fG51K5Ow8XoolHy/7D9ppzlNnF5pp64f620ZhJLA0aPo5bK5LRVoiPvPULy
	 kCCc+uONzM9EQ/ysJ7fsgj2H32at3TEeDPQS3C2aWKPlQRzCUyHqQHkEdAwYhG5xs8
	 cnvg2VjeRMbYA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and bounds bugs
Date: Sun, 13 Dec 2026 16:01:10 +0000
Message-ID: <20261213160241.3094679-1-lee@kernel.org>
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
mailbox drivers, rebased onto linux-next.  The fixes cover OF node
refcount cleanup and devm IRQ domain lifetime in qcom-ipcc, unsigned
channel indexing and queue error propagation in ti-msgmgr, shared-memory
bounds validation in riscv-sbi-mpxy, controller unregister ordering in
bcm-pdc, devm clock/controller lifecycle and shutdown IRQ synchronisation
in sun6i-msgbox, and pre-registration channel initialisation in
arm_mhu_db.

v2 => v3:
 - Rebase onto latest linux-next
 - sun6i-msgbox (patch 6): switch to devm_clk_get_enabled() and
   devm_mbox_controller_register() and drop sun6i_msgbox_remove() per
   Chen-Yu Tsai; drop v1 Reviewed-by following rework
 - sun6i-msgbox (patch 7): add a comment above the LOCAL_IRQ_EN_REG
   readback explaining the posted MMIO write flush before
   synchronize_irq() per Paul Kocialkowski

v1 => v2:
 - Rebase onto latest linux-next
 - Fold Reviewed-by tags
 - sun6i-msgbox: flush posted MMIO write before synchronize_irq()
 - bcm-pdc, qcom-ipcc, ti-msgmgr: minor clean-ups from v1 review

Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: Anup Patel <anup@brainfault.org>
Cc: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Cc: Beleswar Padhi <b-padhi@ti.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>
Cc: Huang Yiwei <quic_hyiwei@quicinc.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>
Cc: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Kees Cook <kees+treewide@kernel.org>
Cc: Kumar Gutta <vnkgutta@codeaurora.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-riscv@lists.infradead.org
Cc: linux-sunxi@lists.linux.dev
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: Nishanth Menon <nm@ti.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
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
  mailbox: sun6i-msgbox: Use devm for clock and controller registration
  mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
  mailbox: arm_mhu_db: Initialise channel registers before controller
    registration
  mailbox: ti-msgmgr: Return -EIO on queue error in
    ti_msgmgr_send_data()

 drivers/mailbox/arm_mhu_db.c          | 19 ++++---
 drivers/mailbox/bcm-pdc-mailbox.c     |  4 +-
 drivers/mailbox/qcom-ipcc.c           | 33 ++++++------
 drivers/mailbox/riscv-sbi-mpxy-mbox.c | 10 +++-
 drivers/mailbox/sun6i-msgbox.c        | 73 +++++++++++----------------
 drivers/mailbox/ti-msgmgr.c           |  8 +--
 6 files changed, 73 insertions(+), 74 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

