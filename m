Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045729;
	b=EhC/qAjwcCJ+6ciEsVKijOsPe5D9Gm250O7hF0rcB6URvdEna951t0nJ7j3E+pBnc+mc
	 oxMpw2bLSFhYOfq3ueBOd63lCIBEmOmlGEajnOh1iqbNhWHQDExxm3g0UTHooHrZ3d0hp
	 iF+aQD7KJK10h0EC0CSh/alH5kGXGUAjafHj97r5r1KNfacCH075tliD36wTdaerPYwg5
	 3N5YxN6OTOiJRsVSJkNLa2z7tWWyF3578VXXyJUVFsu93V/PaKUb5VN4JconTawza5z0s
	 8OaH82gpXc/kPMlpdbBx60T3FCL5Id01T2bauLj0a2UD4GCoVCOwszVgDU72xHFOEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fgDtvSxGdSPzpWwfV9/SKhWC2lzyq49lRL1amunkedk=;
	b=UZVUT6Nd0wiPeNTXfd53YHWGaUTf14kqjqbuR/LQSaS1104NxaYz/1yF6YckwltYOxx/
	 8J0KzyiXgZ6Ww6NxxufpeTEC4blb6QA+RUpVw4M+W1PujVpSBEqGt9tMiOTuK4H6BpL27
	 H+KkiPJRd+wSwK7ImFaxA4sun8mSM0Z/gZbLZG4jnPA3fZJA9lRWVk0TqgJaz8nAPBpK8
	 y+SVOYiBA2sx9aPxTZI1KAL1uzaeMUYySHNWSl1R47p0FNesue/0oPRXWSC9QCcuM7j/b
	 U22yimElyKvWLrb3O5LH3dC7WoRj2wCtuLmV/pMP1YkKPzbjm7VTsqQqD7RhAO+LIew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsfbl5Xu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407B7606A31A;
	Wed, 23 Dec 2026 17:08:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vsfbl5Xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7BD1F000DB;
	Wed, 23 Dec 2026 17:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045729;
	bh=fgDtvSxGdSPzpWwfV9/SKhWC2lzyq49lRL1amunkedk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vsfbl5XuWfGef8Yx6tNErBUbB5hKIB7+9AlJRN5GzzoSl++ICHB97Fsp07cpQ6cBC
	 6tfjbbXMCzt6gDJWJl6SRdHUbqUnEljyKiR/ZmnwPfaCKkk8lLVAQGLVJZ/1m9dk0M
	 7CwUETl7KL+FZevGGmPnHiZuMFNZLoEqoC2jQlfISzF5+Hnv0i+jKpjM+IXw3mRrEn
	 UOj725/PouJPKWZxMgevWhRP++ywfoilxO/wfhlskgZVTf0Ewo812kdGp0TtYoXE85
	 RUYlJ9NlMsYhw75btEYM2QERZPh/nV4TDpqUtN095bgDRfeKYZmnoSwf8ebu6dzzt3
	 5qWfcBKEsihpA==
From: Chen-Yu Tsai <wens@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Arun Iyengar <aiyengar1990@gmail.com>,
	netdev@vger.kernel.org,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	LABBE Corentin <clabbe.montjoie@gmail.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Nicolai Buchwitz <nb@tipi-net.de>
Subject: [PATCH net v2 2/4] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding
Date: Thu, 24 Dec 2026 01:08:32 +0800
Message-ID: <20261223170835.89622-3-wens@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223170835.89622-1-wens@kernel.org>
References: <20261223170835.89622-1-wens@kernel.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

The EMAC RX_CTL1 RX_TH field (bits 5:4) encodes 00 = 64 bytes and
01 = 32 bytes (H616 user manual v1.0, 6.5.10; 10 = 96 and 11 = 128 bytes
as in the driver). The driver has the first two swapped.

The values are only used in RX threshold mode, which stmmac selects only
when the snps,force_thresh_dma_mode property is set. No Allwinner device
tree sets it, so no in-tree board is affected. The following threshold-
comparison fix is also needed alongside this patch so exact threshold
values map to the intended hardware encodings.

Discovered during datasheet and code inspection while working on
dwmac-sun8i jumbo frame support, and hardware-tested on Allwinner
H616/H618.

Fixes: 9f93ac8d4085 ("net-next: stmmac: Add dwmac-sun8i")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
[wens@kernel.org: Added discovery background, hardware test results,
 and note on the follow-up comparison fix]
Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
Testing details:
- Live reproduction on Allwinner H616 (Orange Pi Zero 2) with
  snps,force_thresh_dma_mode before this fix: tc = 31 (< 32) programmed
  EMAC_RX_CTL1 = 0x41D00000 (00 = 64 B instead of 32 B), and tc = 63
  (< 64) programmed EMAC_RX_CTL1 = 0x41D00010 (01 = 32 B instead of
  64 B).
- After this fix (verified together with the following threshold-
  comparison fix) on Allwinner H616 (Orange Pi Zero 2) and H618 (Orange
  Pi Zero 3): swept module parameter tc across 32, 64, 96, and 128 and
  verified EMAC_RX_CTL1[5:4] (0x10/0x00/0x20/0x30) via ethtool -d.
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
index e1cd070914f0..90d0b3822cbd 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
@@ -198,8 +198,9 @@ static const struct emac_variant emac_variant_h616_emac1 = {
 /* Used in RX_CTL1*/
 #define EMAC_RX_MD              BIT(1)
 #define EMAC_RX_TH_MASK		GENMASK(5, 4)
-#define EMAC_RX_TH_32		0
-#define EMAC_RX_TH_64		(0x1 << 4)
+/* RX_CTL1 RX_TH encoding (H616 UM 6.5.10): 00 = 64, 01 = 32 bytes */
+#define EMAC_RX_TH_32		(0x1 << 4)
+#define EMAC_RX_TH_64		0
 #define EMAC_RX_TH_96		(0x2 << 4)
 #define EMAC_RX_TH_128		(0x3 << 4)
 #define EMAC_RX_FLOW_CTL_TH_ACT	GENMASK(21, 20)
-- 
2.53.0

