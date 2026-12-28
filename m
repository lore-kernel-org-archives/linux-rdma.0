Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443945;
	b=2nxKoWh+bbSO3iN5V6anHYYKIslsKYXeAGW4w1qZOxTsdHfYnyOCtv4qZ4VCHFgHMyPc
	 evNs9xET9My5yyRFx/1cQQPbOLVBE9mobsJWfs7DFXKOGhYnpzrYGM29leer3SQAYFOUi
	 eB0EniGcn5V2pQncxILq6UOQQ4DoyOC1cWqJ/tw+4oZoH3WnT0e+LGCJMDPi/17v34Gny
	 Y5QvF7NUYeSj8VmrL4X0IN3aZb0u5hCJ92SHOumnn953hkOADudRzOKNtN45eSv7MPJH1
	 DtzsUIUTh/+i714EfVlmnMNUwNOzbLHouTT6+EdG9uiJHTh/gU+8c0GWCsT+Vynu6/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
	b=TxUdxBRDKdmDlMIqiQj96kU7hDsvu7SV6p2XCn7RYSNp3rUCrjmlRlDLOU3+UhsK6Toe
	 1Os3iFlVe96cfTgzrOgrH2/lOUT8/CxxdGwaSg+VHcl4DYYXS1iYRxWKdrvIb/4Xdm0VJ
	 3Zwe8RPkBM5Uw26R2CvSyugS/Qw/cBQ7auib14mLeWCUlGsgSlr449ZHmeCv6LMba+1c3
	 tH3w/b4eSVDTqxFUDUQwDE6otmk99wWpRSKayYn1i1P8Qh40T4x+i+pEnWy68vKYh0xmX
	 wThuJOY4eJGBVFcp8Hn6Lp8Sz1ZHWwqh9oRRyRE90Sp0IIiFrCQdCXcSra4KMJ+/FVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=sknnfXNw;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBA5606A682
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 07:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBA5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=sknnfXNw
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bca4bb8f23so35895a91.0
        for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 23:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798443944; x=1799048744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=sknnfXNwp/t5fNEeuBBHmViMR74cOMDw+T6P9w5rDkSoZRzrZhllWSmalxRn8enOqG
         ZdgrKQLITbqfT0xP4VVtZalpdPHVfJYnDfkN5Q0HOS308x7OhsdTuGF8nNFd+Jo7gT4s
         vZjDeJ102f9j5BGXU5mnUsjNxR80ynW+G/s+Nc4P00QWfqh1htemoVh1AA9hn6ImUZ7F
         LhSJ5JwLZoLcKuaJLHyQY+aL7AESL9Uc1p9CCh4oUeuA4Sr1AwEYe4iLnWo8sQlzJG0g
         OTVKFuwlbBzUlyGACTYkLvZZcqPS5Ijz+CGekmD6h3TdPPQVipYmb32NUdwTRMoA7kPP
         c8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443944; x=1799048744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=IKCr4FKY89NWxzDBowZF+J50rPjzPX/r4PDwZPAMQF8hE18arC89578tBZSME7CL4c
         bHvx2oUU/kXXt8JCegvNp7OM0qoFCzP7BX5QbLISS8cnC91XZum7AdHR/CjHUebr25hB
         UW9T7QjP2mUGbBlCmkQyyy1/WeFCQjy9TMR2/pxgfx0sjQ1nl/IKJG/gwttqinODs8fX
         PVOb1/TeTB9xZzSmBaqUOye8e88N8Ya0/1ybiJCwh8XBjx2XORNHaVMXtJKeBNsg/RzF
         VAzVuI6U2xhtnVg/bLcLKnhzzlgOcVNja6PNLOOHxfZR3cx0ZbctscZl99ZOdGHB7sHb
         Vy7Q==
X-Forwarded-Encrypted: i=1; AL+hErFZ6kOKW2+WVE5hC/30Pye92T2ps7sOPxMZZXE3Uki8LKOclgT8LyrfOyNql6fII0nawJUEZsZubCQ5@vger.kernel.org
X-Gm-Message-State: AB4q+uH8YXGa2X9ieuwfasb+k+4pT+FuxzHPMAg89HUKa0p89yBXa1tP
	tvVgiAuR/mtv1wphboIuK1VehMzkf26sA+fLo3BsLQQ7ri7HQiaW+Jr8jqJkfXVzixhE
X-Gm-Gg: AZFdTZdDlyhf7iJKSiFVQz0k5gb92YqqQl3lwc0Mv2ryDWHqN1cC9buruAJIxlH0nZ3
	gZ5FxjWjdVJUJaqslcv1u9bxRfAP4HNIb34r1Q8ALmG1npGT98vn/8wJH90Jy83tKgs0o5kQ348
	1hzdX9wZg3dAf6CDMicA2qAwn8kkx21vn06eb0u8KpcmuOIk331R2nwgn9YFCyMUKD4NY0tJf03
	xDrINib9m/8mKu8l3INJYeByJtlPaCeVGwuWTasqjXPEhk/y7YDmY7pntVmYadNj4PJTi42qhgk
	CjsHA7rlqJfdzXFOh+3xCdmDth/ntnBvnWD0E5GIXSHFTqBrQoIJFUYYY1l5zCBgnGmj3iND83e
	5EEh8G9yZ8n+/PrMjKNpyBUqCCz1Ax4LKBSKnTKtCcuWIi2ZtJJXMsSWBT/cVJoKq5zymynvg8V
	PmBiIj/uzZCDcuERs8ApbYjMBcGLadEIbrp4OB6Uf43m2d2t/ARr/cayPfEJBLVg7wEvs0lnG9i
	2obskiNjfTYZp/eZDZz633B3NOOapgyR7u8IQI9SKobuMc5y1K4JPXV0/qmCoakSoVFE0NLB/AC
	GbhtOrTqyiQLvObxJNUUoj3CpvKxRtnh3C2sp9x6c2rD79Y=
X-Received: by 2002:a17:90a:e642:b0:3bb:eabd:ec8d with SMTP id 98e67ed59e1d1-3bbeabdfc4emr7373241a91.40.1798443944407;
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm19848622b3a.26.2026.12.27.23.45.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: sashiko-reviews@lists.linux.dev,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v7] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Mon, 28 Dec 2026 07:45:37 +0000
Message-ID: <20261228074537.3194725-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179838587471.179043.1913617289223448032@kernel.org>
References: <20261223152349.2630576-1-piyus@presceralabs.ai> <179838587471.179043.1913617289223448032@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026 at 03:37:54PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this queue_work() in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) lead to
> a NULL pointer dereference when the send CQ was never created?

Yes.  With a debug delay after the increment and a first connection to an
address that does not answer, v7 crashes in poll_scq().  v8 queues the
work only if there is a send CQ.

> Would reading ibmr->ic before the cmpxchg(), or passing in the ic that the CQE
> handler already has, avoid this?

Yes, v8 reads it before.  With that window widened, v7 ended with one
connection's count at 1 and the other's at -1, and neither came back.
The same test does not do this on v8.

> Would it make sense to also check cp_state before the atomic_inc(), and
> fail with -ENODEV without touching the count if the path is not up?

Yes, v8 does that and keeps the check after the barrier.  With eight tasks
retrying and a 100 ms debug delay after the increment, the shutdown waited
21 seconds on v7, until the tasks were killed, and 90 ms on v8.

> Should this loop retry the QP transition, or at
> least warn or have a way out?

Not in this patch.  The stuck REG_MR also keeps its i_fastreg_wrs slot, so
without this patch the ring wait below never ends either in that case.
And leaving the wait early would free the QP while the request may still
be using it.  This is from reading the code; I have not tested it.

The other points are older than this patch and v8 does not change them.
The use of the MR in rds_ib_mr_cqe_handler() after the state change, and
the map that succeeds after a flushed REG_MR, need their own fixes, as I
said for v6.  The ring wait that does not end while an MR is held also
shows up in our stress runs, with and without this patch.  I have not
looked into the stale MR unmap order or the ODP device reference yet.

v8: https://lore.kernel.org/all/20261228074504.3189928-1-piyus@presceralabs.ai/

pw-bot: cr
