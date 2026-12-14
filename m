Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269902;
	b=e9RiYezQfV/RPLpwY3F84KDG3DtfCkAQf8d9cNBOxgHLv8ZyfgsiXkdWkfAWSuh6A+zg
	 bdxHsyKZykqzHKp9TO5pjHtl+SQqxKAswsCYBUkmuJHPMJHcTUPjo83o1aiVnmfL6ibMw
	 pLUh0dxrf+rCmRa+HybRcLX3K0OmtnR8Hu4mTP8HT72iM5g35R/ihx8zlEf/pv+iZj/9M
	 4XewVKlMjKqvudzVg9k1Xg0X2hH/t7iFn1cy33rN56/RydgmslhHBw9fPkdGDc8mNbWtq
	 WFp03DahEFkh9abIPJWz7VjV+OXdrvBsQIaWJRCUv5xd5r3V/LpWsrB++mRFHZC4b6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C4KuaJJACd8UKmdlyetZVOdpVlUzGlTmZWM7QIlM0Pc=;
	b=Zj3vCE1vtV2KFC2fdcSZC5NxGfX183Sd6/6De+wNuvs8ymXpjecdPLtpjyLx57ShSmjh
	 kKOBjWgpmWvKon1SqBV0CAhYHO/c14teLMWzsFb9RlNHITK1yuSODruNeqYZBFiEmi971
	 tfQ+lfHA7UaFf4hdm+HnNVjang70r7z4+Wlkdk+WSRhx0yHhgJNKj0UGlZ/ZgFYhQxCed
	 +aglT9kllJ2S//xSW375E/n9zI/HvgSj6zLsxoAHTvSb0pV5rRo3GrDphcli74a+uYUG6
	 uBH8/pub0UF6C6KSCD0TPE3+xAM5CgyWLBwrondtBhlTjwe0y1jcl1AM3pZoEwos39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN3p7bAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A18F606A327;
	Mon, 14 Dec 2026 17:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN3p7bAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDCFD1F00936;
	Mon, 14 Dec 2026 17:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269901;
	bh=C4KuaJJACd8UKmdlyetZVOdpVlUzGlTmZWM7QIlM0Pc=;
	h=From:To:Cc:Subject:Date;
	b=FN3p7bAqeZjcUuPdFQnWir16ChCVg5toe8+ToUzCzM1cbZ8cjRmjkVdxXqxpFM/Fq
	 rvA8T1CH6yKH63QeN7Y5zn75KUQy2LRJxvfwpKYdHP9wmlsW1TEU27tthjO/gUxyv2
	 uKOv6P1jk1GoJ0QMBe4raHSVJaqLpSqRqBlo8oXRad0ucDY/pFtNfKABucJZg5JImX
	 PAT/b5s/T7CZlQIDWsXdtJUoLu8VfqriRrP/VxZlpNRY12rLPd2GdX2/OrYx895F9A
	 W0DWmwwEuP3D3p//nzaNAphxggYc2HBc7v9xgs3TeYheQWK6XifIFxPc3CmroN9MIA
	 OdrzXKxLfW8EQ==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	netdev@vger.kernel.org,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH net 0/6] net: stmmac: Fix DMA threshold mode and TX underflow handling
Date: Tue, 15 Dec 2026 01:38:08 +0800
Message-ID: <20261214173815.1457826-1-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

This series fixes six DMA threshold-mode and TX underflow handling bugs
in stmmac and dwmac-sun8i found while developing and testing jumbo frame
and cut-through / threshold DMA support:

- Patch 1 moves the force_thresh_dma_mode TX checksum offload disable
  outside `if (priv->hw_cap_support)` in stmmac_hw_init(), so cores
  without a hardware DMA capability register (such as dwmac-sun8i) do
  not keep TX checksum offload enabled in threshold mode (which breaks
  all outbound TCP/UDP traffic).
- Patch 2 (by Arun Iyengar, picked up from [1] with added discovery and
  test notes) fixes the swapped EMAC_RX_TH_32 / EMAC_RX_TH_64 bitfield
  encodings in dwmac-sun8i.
- Patch 3 fixes the strict `<` threshold comparisons and missing `else`
  clamps in dwmac-sun8i's RX/TX DMA operation mode helpers, which
  shifted exact boundary values up by one step and wrapped maximum
  thresholds (128 B RX / 256 B TX) back to 64 B.
- Patch 4 calls stmmac_enable_dma_transmission() at the end of
  stmmac_bump_dma_threshold() (including when tx_threshold > 256) so TX
  DMA exits SUSPEND after a TX FIFO underflow instead of stalling queued
  descriptors until a later packet or TCP RTO fires.
- Patch 5 renames mac_device_info::irq_ctrl_lock to reg_lock, passes
  struct stmmac_priv * to the enable_dma_transmission DMA op, serializes
  all live EMAC_RX_CTL1 / EMAC_TX_CTL1 read-modify-writes in
  dwmac-sun8i, and guards sun8i_dwmac_enable_dma_transmission() on
  EMAC_TX_DMA_EN so a racing poll demand cannot restart stopped TX DMA.
- Patch 6 unmasks EMAC_TX_UNDERFLOW_INT in dwmac-sun8i and returns
  tx_hard_error_bump_tc on TX underflow instead of tearing down and
  flushing the TX ring via stmmac_tx_err() at a stuck 64 B threshold.

Base & merge notes:
- Based on linux-next's pending-fixes (7d241b547281, which includes
  net-7.4-rc7 and is identical to netdev/net main at
  commit 035e85510185 ("macvlan: reset conntrack on broadcast delivery")
  under drivers/net/ethernet/stmicro/stmmac/; verified clean git am -3
  on netdev/net main).
- Hardware testing was performed standalone on next-20261211
  (b9e6e52465c9), then trivially cherry-picked onto pending-fixes (only
  an include-block context adjustment in Patch 5) and re-verified with
  W=1 C=1 compile/sparse checks on arm and arm64.
- Expected merge conflict with net-next:
  - drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c: trivial include
    conflict at the top of the file between <linux/bitfield.h> (added in
    net-next commit 22fc89783468 ("net: stmmac: dwmac-sun8i: emit pause
    frames when the RX FIFO fills")) and <linux/cleanup.h> (Patch 5) --
    keep both in alphabetical order. The remaining net-next changes in
    dwmac-sun8i.c (including commit fa54bbfafb9e ("net: stmmac:
    dwmac-sun8i: set the RX FIFO flow control in the RX mode setup") in
    sun8i_dwmac_dma_operation_mode_rx()) auto-merge cleanly within the
    reg_lock guard.

Overlap notes:
- Patch 2 is picked up from Arun Iyengar's earlier jumbo-frame series [1]
  so the dwmac-sun8i threshold fixes can land together cleanly.
- Patch 5 intentionally uses the same `reg_lock` name as James Hilliard's
  complementary net-next series [2] (which serializes EMAC_RX_CTL0 /
  EMAC_RX_CTL1 updates in dwmac-sun8i) to minimize merge conflict.

Reproduction & testing summary:
- Patches 1, 2, 3, 4, and 6 were all reproduced at runtime on real
  hardware (see per-patch commit messages and footers):
  - Patch 1: broken outbound TCP/UDP (SSH timeout while ICMP worked) on
    Allwinner H618 with snps,force_thresh_dma_mode.
  - Patches 2 & 3: inverted/shifted/wrapped EMAC_RX_CTL1 and
    EMAC_TX_CTL1 encodings via ethtool -d tc sweeps on Allwinner H616.
  - Patch 4: live A/B reproduction on Rockchip RK3328 (ROC-RK3328-CC,
    1 Gbps DWMAC1000) sending finite 32 KiB TCP bursts to Orange Pi 5
    Plus (non-stmmac peer) -- 208.5 ms TCP RTO stall (TcpExtTCPTimeouts
    0 -> 1) on unpatched next-20261211 vs. 0 stalls across 3 hardware TX
    underflows with Patch 4 applied.
  - Patch 6: repeated TX underflows triggering stmmac_tx_err() without
    bumping q0_tx_threshold on Allwinner H616.
- Patch 5 fixes a theoretical hard-IRQ vs. TX/suspend/XSK RMW race found
  by AI code review audit.
- Full series hardware-tested standalone on next-20261211 (b9e6e52465c9)
  on Allwinner H616 (Orange Pi Zero 2, both default store-and-forward
  mode and snps,force_thresh_dma_mode), Rockchip RK3328 (ROCK Pi E,
  DWMAC1000 forced threshold mode), and Rockchip RK3568 (ROCK 3A,
  DWMAC4/5 MTU 9000 store-and-forward mode).

[1] https://lore.kernel.org/r/20261112-sun8i-emac-jumbo-v2-1-aca0cf23cf17@gmail.com
[2] https://lore.kernel.org/r/20261207-submit-sun8i-rxall-v1-v5-4-218cf8d99913@gmail.com

Thanks
ChenYu

Arun Iyengar (1):
  net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

Chen-Yu Tsai (5):
  net: stmmac: Disable TX checksum offload in forced threshold DMA mode
  net: stmmac: dwmac-sun8i: Fix DMA RX/TX threshold comparisons
  net: stmmac: Resume TX DMA after underflow in
    stmmac_bump_dma_threshold()
  net: stmmac: dwmac-sun8i: Serialize RX/TX DMA control updates
  net: stmmac: dwmac-sun8i: Bump TX threshold on TX underflow

 drivers/net/ethernet/stmicro/stmmac/common.h  |  6 +-
 .../net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 56 +++++++++++--------
 .../ethernet/stmicro/stmmac/dwmac1000_core.c  |  4 +-
 .../net/ethernet/stmicro/stmmac/dwmac4_core.c |  4 +-
 .../net/ethernet/stmicro/stmmac/dwmac_dma.h   |  3 +-
 .../net/ethernet/stmicro/stmmac/dwmac_lib.c   |  3 +-
 .../ethernet/stmicro/stmmac/dwxgmac2_core.c   |  4 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c    |  2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h    |  5 +-
 .../net/ethernet/stmicro/stmmac/stmmac_fpe.c  |  4 +-
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 19 +++++--
 11 files changed, 63 insertions(+), 47 deletions(-)

-- 
2.53.0

