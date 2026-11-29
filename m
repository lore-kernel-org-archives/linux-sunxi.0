Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929397;
	b=HjmSsPAIfv4ioxvjy22I3jUVL6+ukk9OdCQBU7KWoljdMpTeD22uzOq6FeALp3ibxY8K
	 4T30P6pySCwK/592AKcJLMAYhRfOJ5IP8/fFkJyxXeEbIX0IizLOGuKHztKFqft23IGjK
	 yawy7c9clgefeU6U5o0MWpsSiwWWI70XDg76FKj7ZHIld4sd8vTaMMjhRcBG6+/dbNL3l
	 NeHyfsuRclSH8FS1Pmf+6ZZA0Ad3fkYQWa5FwUpBHRh0v1OtFOnt3gSN3Ul4kDB7a+I2S
	 rhJ9u/7B6Gq4Pb+zbkVI5uk3ya85Iz5axJkkfs8ukkwcM9HztVtpTx7oYnqF/MleMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
	b=IbU5L6xeRHqvqByN1jmeWi19L2MGaOwMtWFIkb0upi7j/IHLl6lGXOF1tcq3uvlPft2Z
	 7MxC109Fhkp6PfoxUuJWhIjBRKuowaqAM0HcCOTdDF/uQnTDbfGlS5dPoMlYNldI9tSAa
	 Ftc4UhqYzG19FZ8OcY5arcjl71alQLO9PtiADADM4BucnmG2cDIpZ3Xzsi95ULDeA1ZBD
	 oHxlIhbCLv6abPI4I1/P47TFO94RGfK+5WXM6g2Izw6I9JsHPpnsMDmFGRq/m0bwBlY7u
	 6Jyg2tsh/3VA9hjSNirXmBnukzDPHaGYMkBIWi4xScMfNRXLmfyrU7SMA6rqZzSILGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NqxaQx4g;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29321606A323
	for <linux-sunxi@lists.linux.dev>; Sun, 29 Nov 2026 05:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29321606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NqxaQx4g
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4fb5d96b3so141951047b3.1
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 21:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929395; x=1796534195; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=NqxaQx4gU00DcwOzUldM8wpn2fKUIRILNcl97pLH/7AC5ybAUvdS7ZiGmb4RhS+iUs
         7uLP4lmX0wOUsu6UXjKOg4/GqwYkXsqur0HGW+QxYuQjYvXqwZwoIxHxisaZwRaUfnMm
         7gcqm9EzhRdHN9crcIwbifLtAP+ACnaraypNE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929395; x=1796534195;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=EIPISjYvb+dQAgamLKrC6BRBjlCeCy25HjHkPXsbkWhVYCPYKFxmzY/DG0Y1rzVwP2
         N6LYoDc7Mj7scYmhZ1TYDXJ+ntzIYJlED7v4vo6a2wXGGPhLAX9qcem10x/zAxnvji4q
         5dZ7KsSqV84mD6CIK/7+vGzX/5v3f5X4MrptcZpJQ5cAch9Mw9qagt/dZfvz+06xUWMT
         nOhKDwY4K6Fei5tuVLBKYDomzzRm22joB9ZuDWQo8nUD7Bv/bMvr/4xGCkCMX8gwvhJy
         G+4GUdwH+4JSowzEKiLHU22flGMbfElN+blogAGwtrJmv/clIhnAd0R7VNQGhlgQWrvh
         fyQA==
X-Forwarded-Encrypted: i=1; AL+hErFzoswf1ZpS5Y/MEUGKdZB9c0SDQzQc6+j5ghuOrqsOE/ejbKtktXpkeaIOblRcwQ37MMWYwpF3ILu8HA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Uebs/DcjY/VrurXkbpmXd/JoweZKGUCxH3Le+/mxphpcGJtjw
	znYb3TAj5wVwyq/rE2jLY+Rp1DICOx3REa1+Fj/ryzMSpPfJ34UykC+rw5usa99tubE=
X-Gm-Gg: AZFdTZceqTPQvd/wO9btLrgmToWVjkaaPDBozwS/SEd8GkBVwmc5PFwg0ywCEe+ibd9
	s8qs/lmMytfGYEadAp/ssYAu4OoXyUdcoI7/GOb54YI3S7M3URgzhA4y7r+t2e+aTSKVTE0R6Is
	yWGW7Prvq38hqmtdE9lzFOmgc63dvGhiajNu5vAKeLCyczLxgHSS8vVrnYLvN72joL69zw3zJ3T
	DHtXx7bwYqH4OzvFQMsHicCdC7zjQwHLkmnxM2VfESALtfSSGSH+5SbAYT508AiGSRsMrD5ag+L
	zidcNyuvnqju1r5FJzxa29FNQcGQWzeZfM7M8mULK8ZdsilY6W8fDW+uUDL4UlU8odTbM+MeQaZ
	6n4sv7MjXahaLFZdbqlktPQ0wXp6YCoTtuDru1LiLh8uhqVIbIqcfhXCHvPVtH9JXsVD8bD6xQ4
	ea4rBUidsArUiFir7TV6op1HNmE4VyHiN4I2u0vAzOvfIS4pyy+tuySMH3hk63SxNMFIYv4BFAf
	CyV3znzEk/xsB7lhmXwCUwJnNVyz9XEQtDG+0caTjcox8BsGl+aJ/tYYTAH2Evnj86RRQsnnGpK
	k+9+WtZmkSd06HNRjxUEFIL4euS6Gjc/9V8POMUazeYgyageNLMJfBwCMuPu+eyiFb085aj3YwQ
	zTGPOsLp51Q6QiR+9H4ayganuntKuBQWSInyFyhMlyyUG9Ap6FBj16Pop61AOkVgoZBKfN2k6oC
	TDSjwC1U/426Ye7XAvo9NfZ/nGZm9rzmYtMZSOJfPk+4Uwqg8mvIGAQwAlm73rln0ATDKCoo8+7
	quKMJEwJbqZOj8Pgpg32r4=
X-Received: by 2002:a05:690c:9986:b0:8b4:c8f1:666f with SMTP id 00721157ae682-8b52047a8a1mr106267807b3.17.1795929395170;
        Sat, 28 Nov 2026 21:16:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm114089737b3.37.2026.11.28.21.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:16:33 -0800 (PST)
Date: Sat, 28 Nov 2026 21:16:29 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, Niklas Schnelle <schnelle@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev,
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-um@lists.infradead.org, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
	for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
Message-ID: <awu1LR649K_1PMrJ@chrisdown.name>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Harry,

Harry Yoo (Meta) writes:
>While I tried to make sure the sweep is exhaustive, there can be a
>missing conversion. However that is not a correctness problem:
>the objects are just no longer charged to memcgs. Patch 13 adds
>VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
>missing conversion.

This series looks good, thank you. But in terms of documentation, I
think we are a little bit light on where the SLAB_MAY_ACCOUNT
requirement is written down. Right now it's only written next to
SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
adding __GFP_ACCOUNT won't see it. Could you also perhaps put it in
the __GFP_ACCOUNT comment in gfp_types.h and in
Documentation/core-api/memory-allocation.rst, which both still describe
__GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
also still says that only KMALLOC_NORMAL objects are skipped, so that
could be fixed in patch 14 as well.

I wouldn't block on that, but it would be good to improve this. I've
looked through these and am happy with them, and have tested where
possible so you can add:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1, 13 and 14:

Tested-by: Chris Down <chris@chrisdown.name>

Chris
