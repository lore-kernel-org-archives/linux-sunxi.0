Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797735549;
	b=hOqhHGwEWGXpMFKL3m+gXHjE0Fm1UdUvQhRZsf9j/+EBEbeyJD2BByWaY1hQT0R3rpjU
	 ncqA5kianBALgUMLX4W7z3iAkJbxNydVF7VNLaNaEmplUhBF5gKHIjMjjKUBFm1ZmcFf4
	 hLPZwx4/pTvbcOanKufhRJwB6iH3TjtF8PlLlCuaRvwPDc9wmC3swgZzkggen4Rnmli0f
	 h1nrCKPqTZ9gGt+3Xa+/6OYnx6D8LpDzBgt+mPm8t2scyqwcjQf9aKGtgOwLbE8Dk1R35
	 LuVKkr7l7f6VhCs/n3q3naNwWN53JS8h70mCZyPpOkR1+K2ppIqgRT9o0ttK3WDJdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797735549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
	b=BHmhr8pZeLJa2Zll2/1FEbE9iLJbB66/2mVnnpTgGPBA2Kqq9ZB3eDa17/h8mlLhcxPS
	 rmYRE5y73RArDEZdKDqWY2jy14h7UmRe+D4yqhYkwJayGaeMgm6tPAddEx6TapyUExkzi
	 RgytzPOber5KQRbuEaHRTyjdwbVDgPVgSkqyaC83WnVKaw8QWBFRpJtUgRsv8GmdBwdfF
	 MMvAWWWg62m45j4yl3b6M7ZoeL0+xLluHu60Reis9w0zMP6J1UxLgNH3BddEcgE5yqv8T
	 y87JQS/xhLb0FwePNRrgiwb5uHLcESFBx5yU4Fz/3KEyIdZf/fXnve+YxAq1urL6AhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5U2AOxC;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D3B606A31A
	for <linux-sunxi@lists.linux.dev>; Sun, 20 Dec 2026 02:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5U2AOxC
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86621a2b4b8so1074197a34.1
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 18:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797735548; x=1798340348; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
        b=D5U2AOxCUak+unaHdBUSwCRoLgK/DMEaiNAsriNXtBZ2e9TRJr6f+sq0JnxkMlw1h/
         OYvzr7BZm3OaK888kaU9K3TpMwzZ5PLxk0Xu7Mcsu54TI/UeSzmyc7hzX9im8es3BJB7
         yIwrjxbnO5X23kdm5ZkXC7iC4RVWlFM90v9L+X3iFxwwvSqrnZHQJylsL9wL//tkbtOW
         PE0YK9FvIG3FFp/uG2Sw3C/0SNbZYTQ/Y/cGm6k7+Dymql7+khw7sKQC5Q66YIrSicM0
         rXn5dDRqsTnIg04JH3P+8Xm/65p41Kyc2LRMFX61X9dvNo+XMuy1Un8PdStCFe/cYkZw
         kJog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797735548; x=1798340348;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XC5wUgbo/NyERJj7MnM2B07BBokP4HxAnHzZrPkOllE=;
        b=IV4D70fTzyqKg6l+s3id+a9FMurgfQLr3kYx1YKmlfu5/XyqiRs8NNZP95OdWvBznG
         4ZdPTuO9imN7AliDPV8MLG8FmO6a3MDvUlQaB/eozwCkR+ER+oA7lyacMUiuYeAhpbCd
         v4yCwX0LcguftEz0Tl3OkheL/GnHtDjc/O7/bwFDcuIfvt1P5bj98gR4FhtPV9WTke5c
         9rTfXUVLCxxILN3+aAtBD95cCrDpwcQ9CkWGKGu9GEBHMrT7SRe4rq32f12EUUWcPoqE
         chyWGPkN+6zdSJc4peN23JCVgJOw7+raWtG+jhuq+c9LDy2bFcb9oeQ2x91yjnRIRlK/
         hbJg==
X-Forwarded-Encrypted: i=1; AL+hErHUiQV6TPf69dEJTQqa2QkPANXuzOImIM+mDIW35aNvVyuhsQafFRSI5udjnc7Q6F6QpQgHfArCEVeKIw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyXjcys5j/GLk0pfYZIijwQi4abjMPnvykLn28F/ZN6yO9VnpN
	nEOc8iCXBrL80uyMIUCx7zjfv+sJTtzEP7PhSR8GX5KX1lMN5ObL0LBi
X-Gm-Gg: AZFdTZdOoJFqHCzrF3E//7DIc74HRwhl5mis4eQw5cwtSJ9oTDNXhtu7m/9HoF0IS2U
	J+DpEHQ8TEMY5sXxGf0kqFsd9rrSIA6O0Xu8tJeZorI5aBcN0qgFu7RUaGHXguVRDv+7NekfAJs
	juCOjDPl9fBHzatjhBENW8SSM17v4HcjYY1mmDLkJuEzTFEvPw8XesRkElG8ANEeMbHm/W/wMKK
	aqdifeMYJAiX3x4h+ifXiMwaN8kuHEEjdwDNbzR2GiUP5/tyhM5Gibg8I/vwOGK3+LVelGF2TbB
	B/XJtFjzzHib8iF22M0+vZFajFb9F0RxXeu8pXdScEGYHmvpyfgkblbnR4DOrYy/OHwQLtyqsn8
	mdMX0EkGoHZggBSEfnQ99HkOO6yQyJ3Z+C0v0o9/joP+4RRhHVXhdPALgZH0pdoDUFA3b4DWTdI
	Gk+/OCw5ZsKJlFJ0rNz3uzMDw9IKtbI+PJtntanz576r4UtrSVk7sHfHjskXn1ht2qbceiyhfe2
	0M3ZYhm9KRcPnN73At61j7CLwcOdWd2MP6/Zqw4QJCMVo67YJhyUd4vhO+Kbt1cvuiC1/sg4PGe
	CS5JrFelJ0WZFN6kw9Gbl815BIYbPuiMowKjoYsICB4/PTIp2F00b9mRVwKrngqKWkTtRx9B14Z
	1wh1Wsdak7+BpNKjCJOiNmXIJlXbfd90dX4WYZdo9uXV02cyilztWvLurqVT0r9I+Ky0qB6EySz
	lfRccjnKjMHuS3cSkae7Ar9Jy6kZo4vScKUYGzpfWqCSxWVyjuup6F9dtLssEnfAlaDLaflBVBq
	Qs=
X-Received: by 2002:a05:6830:411c:b0:829:8a9b:de79 with SMTP id 46e09a7af769-8664e5350fcmr2138806a34.4.1797735547660;
        Sat, 19 Dec 2026 18:59:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1e1fabsm3751305a34.18.2026.12.19.18.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:59:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH net-next v7 0/7] net: stmmac: support ethtool rx-all on
 sun8i
Date: Sat, 19 Dec 2026 19:58:55 -0700
Message-Id: <20261219-submit-sun8i-rxall-v1-v7-0-7caa457267d8@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XQ3WrDIBQH8FcpXs+hJ/GrV3uPsYujObaONumSN
 HSUvvvOssJCRxiIctDz+6tXMVBfaBDbzVX0NJWhdC0X7mkj0h7bHcnScC1AgdUaQA7neCwjL60
 vsr/g4SAnLcFam1IGVKAE9556yuUyu6+ipVG2dBnF288OE++Uxm/2franjzNHj/eGiAPJ1B05a
 LvxPgXjfLRgKGQXQLuIsULKOqG1wTWmUT77Wd+XYez6z/k5k56xf27OQ0mrnPPBOUjGvuyOWA7
 PHD+LEywVs6YAK3VDqsqRZ+8elepXAaXXlIoVpREteEUW6VGpl0q1ptSsYAZASmzo6lExS8WtK
 YYV0D5l34QQ/ip2oejVf7GsOF9no7LSOcWlcrvdvgBT36X+gAIAAA==
X-Change-ID: 20261122-submit-sun8i-rxall-v1-2666ccf2a020
To: netdev@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 LABBE Corentin <clabbe.montjoie@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Ong Boon Leong <boon.leong.ong@intel.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Sam Edwards <cfsworks@gmail.com>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

On H616 the PHY can count a bad-FCS frame even when it does not appear
in a packet capture. Enabling rx-all lets a capture see the complete
errored frames the MAC can forward. On this hardware, a 64-byte frame
with a bad FCS reaches DMA, but a 63-byte one does not, even with runt
forwarding enabled. Both lengths include the FCS.

Patch 1 prevents both receive paths from counting an error again when
a poll leaves a descriptor for the next poll. Patch 2 relies on this
to count a split frame once, even when its last descriptor is deferred.
It supersedes the standalone sun8i RX checksum-delivery fix [0]. All
seven patches apply directly to net-next.

The checksum drops were observed on H616. The race between phylink
and XDP reconfiguration was identified by inspecting the driver and
checked with forced callback interleavings on the host. I have not
observed that race on the board.

[0] https://lore.kernel.org/r/20261125-submit-sun8i-rx-features-v1-v3-1-79273f18a028@gmail.com/

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v7:
- Document why address-filter status on accepted frames is not a
  receive-error drop condition.
- Rebase onto current net-next after asynchronous RX-mode filtering was
  added, retaining its updated set_filter() callback signature.
- Put the sun8i RX status override in the existing MAC operations table
  rather than as a standalone mac_device_info callback.
- Count a runt once even if the MAC reports an unexplained error
  summary without setting the length-error bit.
- Narrow the reg_lock comment to the registers it actually protects.
- Link to v6: https://patch.msgid.link/20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com

Changes in v6:
- Check RX ring space before decoding the descriptor in both receive
  paths so a deferred descriptor cannot update error counters twice.
- Preserve the error counters from the last descriptor of a split
  frame while counting the length error once.
- Rebase onto net-next after the RX FIFO pause thresholds moved to
  DMA setup. Rely on RTNL for rx-all and RX queue reconfiguration.
  Keep the per-MAC lock for RX_CTL0, which phylink still updates.
- Link to v5: https://patch.msgid.link/20261207-submit-sun8i-rxall-v1-v5-0-218cf8d99913@gmail.com

Changes in v5:
- Count short complete frames as length errors and keep frames too
  short for an Ethernet header out of both receive paths.
- Opt the checksum fix out of AUTOSEL and document the checksum and
  split-frame handling that older RX paths need.
- Pass the MAC context to set_mac() and also serialize RX_CTL0 updates
  between phylink and XDP reconfiguration.
- Make either skb path use software checksum verification for a frame
  marked with a wire error. Document RXALL register ownership on reset
  and at runtime. Route live RXALL updates through the standard stmmac
  callback wrapper with the RX clock held.
- Link to v4: https://patch.msgid.link/20261203-submit-sun8i-rxall-v1-v4-0-af22aec6ae13@gmail.com

Changes in v4:
- Serialize live RX_CTL1 updates, including phylink pause configuration
  and RX DMA start/stop, before using the register for rx-all. Sashiko
  reported the ethtool/phylink race [1]; Codex helped implement and
  check the locking change.
- Record the H616 checksum status encoding and the two stmmac checksum
  fixes needed for backports in patch 1.
- Link to v3: https://patch.msgid.link/20261201-submit-sun8i-rxall-v1-v3-0-01aa6280e6ae@gmail.com

[1] https://lore.kernel.org/r/sashiko-outbox-247233@kernel.org/

Changes in v3:
- Carry the checksum-delivery fix as patch 1 against net-next, superseding
  its separate net submission and removing the external prerequisite.
- Rebase onto net-next at 0a837a30e55b, following Willem's review.
- Link to v2: https://patch.msgid.link/20261125-submit-sun8i-rxall-v1-v2-0-4de03fbde087@gmail.com

Changes in v2:
- Drop the RX_CTL1 lock and leave DMA start, stop and mode setup unchanged.
- Align the EMAC_RX_MD definition in a separate patch, as Andrew requested.
- Apply rx-all alongside the other receive filters, independently of RX checksum reporting.
- Link to v1: https://patch.msgid.link/20261122-submit-sun8i-rxall-v1-v1-0-607789772c56@gmail.com

Standalone checksum-delivery revision notes:

Changes in v3:
- Explain how both RX paths select their decoder and why the default
  is installed after descriptor selection.
- Clarify that moving the checker enable preserves its behavior.
- Document the checksum-status requirements for stable backports.
- Link to v2: https://patch.msgid.link/20261122-submit-sun8i-rx-features-v1-v2-1-24a2564f6edf@gmail.com

Changes in v2:
- Submit the checksum-delivery fix alone for net, following Maxime's
  review. The RXALL feature will be submitted separately for net-next.
- Link to v1: https://patch.msgid.link/20261120-submit-sun8i-rx-features-v1-v1-0-5058fecba6b3@gmail.com

---
James Hilliard (7):
      net: stmmac: check RX ring space before accounting descriptor errors
      net: stmmac: dwmac-sun8i: deliver RX checksum errors to the stack
      net: stmmac: dwmac-sun8i: align EMAC_RX_MD with tabs
      net: stmmac: pass the MAC context to set_mac()
      net: stmmac: dwmac-sun8i: serialize receive control updates
      net: stmmac: add common RXALL handling
      net: stmmac: dwmac-sun8i: support ethtool rx-all

 drivers/net/ethernet/stmicro/stmmac/common.h       |  12 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c  | 145 ++++++++++++++++++---
 .../net/ethernet/stmicro/stmmac/dwmac1000_core.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c  |   4 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac4_lib.c   |   3 +-
 drivers/net/ethernet/stmicro/stmmac/dwmac_lib.c    |   3 +-
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    |   7 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.c         |   2 +-
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  10 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_fpe.c   |   4 +-
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 101 ++++++++------
 11 files changed, 219 insertions(+), 76 deletions(-)
---
base-commit: 88c9578b625e9f79217bab3aef1ca6697d5d08f8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261122-submit-sun8i-rxall-v1-2666ccf2a020

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

