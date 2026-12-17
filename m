Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545833;
	b=RPhnL6tJPuj8I95CixquRN5Byaho/SEp3vOOdcRG4viSNTeUMniUTjSCoqAmBzptqmeM
	 vOJI8aie3q4quNdNozsKGdrkVrsvcCMsbEqRRp96kL48AK47q02o6e2b2qjp+MS3Wq7bH
	 peWMnWXzPLVldhkxf+AbWv/oc7MAWdmj2DwGqIrRd+YidcjvcPILzhOXVmT8abz1BgvS/
	 sFBezHy6K4wVlStxQhXpNEh3qzFO88b4tn5YAedltv4Tly3KOdSSZDaMb0z63xAXWxDmn
	 7jW/WNi5Xin0bCuLAFt2Ol+EmtnP5kpQKwS5Ffh89SWTkg5wXI9v+VlVGbxZxSq5d+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XzPTh3d8muAk0fuGaPUppKACQAv3IsHuwoCjE5w8shA=;
	b=Tq3/z7kwHbMEF7pLyetTzeYFCyy+wQg5hjXwEoGAozkPVSPKiWyGIzkrn8DlN+FxLmPq
	 MCHGYsvz/MNdBd0PqifXQMOvC04+A49HBE82D0O++mxonx70RlQPEZfKcmIBVOxmJfHWC
	 bJzndeUY/x8qiGxYXH6QPCRutuD97BSiKJ4EhBknAOKqkeeKSAW+wh7PVxS9xpZT4L90h
	 JYfkKZr+Wn4QgE4Izp1HvkkQYwZLvWzCI+q/evgOKNB/KmN+3f94pPR0AfHekc5Wg+sBW
	 gsKAzz98d336A5J2tjyXJWHqhk+1LWDW9hgTO54g52do26mvqrE5WnvTRUFzvJnW4kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8tFTkYh;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA12606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 22:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8tFTkYh
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1aea1b463so132569a12.1
        for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 14:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545833; x=1798150633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XzPTh3d8muAk0fuGaPUppKACQAv3IsHuwoCjE5w8shA=;
        b=S8tFTkYhTeXmyo2G8JzPK4pBQXWWdtp3Uv+YljkTulLmZP7OBOLpdY4B3UXzf0XYF7
         djNLeo280ApMN4ttekZ68FKmLruznsfqZpJp/PyrQ8EHG2lqUZW+rly4/R4YUMHcV5cd
         P8Gjs0Gg38tEld+vxLhoJkYTHMflzixyZro37G2pB22/4NivCXNkmWsxDRbm+OeA+SmB
         xu3gjVblAd/r/kYlR7DSMa/5HrGRe+v4du3cgQdhOUA3UFHx84XjvQj713kEMDSwM2mM
         3DuYAXMp6AVGfE19DL5YBCXaQBvECfamlsomSejjMPgkytwjV7Tka+gwRXz96VubF+1m
         3Pfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545833; x=1798150633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XzPTh3d8muAk0fuGaPUppKACQAv3IsHuwoCjE5w8shA=;
        b=EwW96S75Vb+ET6SnQCDOaNyyDB1LkEC/7NT4K/Q4ocNhrt27xYktPrjiN86rAsT9gN
         B6ZbaLx9qNn0ziXQ6qyS6rXvgx4m0E/8i+TKb94kxPfjAEe2SettM2auafOha4HzekSE
         xIoWPNTmP0wV6sgZSu0j9l71SU0R6fCrxWPWZv8qdzmgith/jTdfoA2EgAeTz3qpGSWX
         WDusiTYRMszjJV176UhbODSk8yIoEbfm8DrUfBy1GFSfxd7IzvF+duiKd4KlIcEys4sV
         SZIxXUczdUgGZb2/yPxWhga7TFpdix4Neo+Xx5jgHrq7EIyluJk5MwPLghrhmXeLw2+r
         lWiQ==
X-Forwarded-Encrypted: i=1; AL+hErGqTVANA4FwRTsL1+CsKIKvpKQbJyHbeULLlHGy/ol93+smVcwiab5LO+fpX3R8FuRbDzM4LADyM5Xw@vger.kernel.org
X-Gm-Message-State: AB4q+uGE/NuNtUW1QTUKibx9gFmnA/pVDY4k3s6ZFhRg2+DzYSlJnitH
	xEVOYsBwGZyW8vI2N1et9quk9AHZY/Zj0YS7FqhbGDPsv5DOia6/wuw3rxwPyacbJN8=
X-Gm-Gg: AZFdTZcEqQSRm2XsPK75U6GjNbhdhmS2HiJW217iS3y6Hx3IKc/W+ga78RXHYcS7n9G
	e5WUUd5ff449fdfhg13b/Tw+Vr9CBbQDatPR+KhCjE6sRXVX2N79kDKwxhuEgQIq9YnMPQxyggn
	K1wiAJGzcp+itaVQUSMo7rzZn7iTOsEq+9Q4qeqTE4MFKHXp2EiUfh0d9ixJdfAzBR5A3dSNKnX
	86NCICKozLNcTSDGgSLlsjIw4KGew3Nv/Ec9OH2IfVO2lhUoZaK7rjc7cUtL/MomuJ3z78WmFXw
	zZVgDcNQyrgxPlgUw7bnrWWhZsHEkF1sIOMe00wxikbxw/Xjp/vqMsGNbJ1UobnlYFRpq72V3Lr
	LkeD+9fqkHQxSDEdVCZ8RSQXihldt7lklyqIa0Ph3ucFQ57306zw9rWibrV+E8QWpUsO/PxrBMA
	/2gUjlZMAD1X+pNkpKzuKmgf8/JCNzCJo9p2KwVRlcwEwpis1U906ddytk9e63ZVUuLyqNyTpV6
	WbloKhAPn/dd+0GojYajeadX5DB9IKGcyUtFPVVBTyD1cuR71CAGWxsajpWcwR7wl+STnD838on
	ilAZCkQ4JLOdGngNX0Ji+QIOyZQ+uOmkoD3uKPMs+OBsDY0IOWbsjnLOVE3AUQlHajkNbjvDDJI
	QT7TB1qSL0vPjbvCCeCOhd6N01Xfck1cm6dTsOKpiCBjv1tDJv6jnRnl/iwfolRebcs5FDxvd/s
	vFxQ==
X-Received: by 2002:a17:90b:3b45:b0:3ac:9c37:9422 with SMTP id 98e67ed59e1d1-3b96f5b0d0amr4573702a91.2.1797545832532;
        Thu, 17 Dec 2026 14:17:12 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm18468484a91.16.2026.12.17.14.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:17:10 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org
Subject: [PATCH rdma-rc v2] RDMA/ipoib: Check that a new child's parent is an IPoIB device
Date: Fri, 18 Dec 2026 07:16:56 +0900
Message-ID: <20261217221656.129049-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261217125121.GW32164@unreal>
References: <20261217125121.GW32164@unreal>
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

ipoib_new_child_link() only checks that the IFLA_LINK device has type
ARPHRD_INFINIBAND before it treats the device's private data as struct
ipoib_dev_priv. The type alone does not identify an IPoIB device: a TUN
device can be given any link type with TUNSETLINK, and a bonding master
takes the type of its slaves.

An unprivileged user can create a TUN device in a new user and network
namespace, set its type to ARPHRD_INFINIBAND and request an "ipoib" link
on top of it; rtnetlink loads ib_ipoib on demand for that. ipoib_priv()
then returns a pointer read from the TUN device's private data, and the
ca and port fields behind it are passed to ipoib_intf_init(). On
mainline at commit 36727e33dc6a ("myri10ge: fix arm64 build error"),
with KASAN and run as uid 1000, this ends in a general protection fault
in rdma_init_netdev():

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000019: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x00000000000000c8-0x00000000000000cf]
  CPU: 1 UID: 1000 PID: 105 Comm: python3 Not tainted
  RIP: 0010:rdma_init_netdev+0xa2/0x140
  Call Trace:
   ipoib_intf_init+0xa8/0xe70
   ipoib_new_child_link+0x265/0x4f0
   rtnl_newlink+0x1194/0x1f30
   rtnetlink_rcv_msg+0x732/0x9e0
   netlink_rcv_skb+0x11d/0x350
   netlink_unicast+0x68f/0x940
   netlink_sendmsg+0x815/0xf50
   __sys_sendto+0x33a/0x390

Also require the parent to use the IPoIB rtnl_link_ops. ipoib_add_port()
sets them on every IPoIB parent before registering it, and child
interfaces have them as well, so the IPOIB_FLAG_SUBINTERFACE check that
follows still sees child devices. With this change the request above
fails with -ENODEV.

The problem was found, and this patch and its description were written,
with the help of an AI coding assistant (Claude, claude-opus-5-5). It
was tested in QEMU (x86_64, KASAN, CONFIG_INFINIBAND_IPOIB=y, no
InfiniBand hardware) with a reproducer that runs as an unprivileged
user: without the patch it triggers the Oops above, with the patch the
request fails with -ENODEV and RTNL stays usable. Creating a child on a
real IPoIB parent was not tested.

Fixes: 9baa0b036410 ("IB/ipoib: Add rtnl_link_ops support")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Changes in v2:
- Fix the Signed-off-by line, which was malformed in v1. No code change.
- v1: https://lore.kernel.org/linux-rdma/CAJ3pJaXDzGoEMJ_0YTjzo42Ka3vMrjU4Bzavcg8no4=HUi-FhQ@mail.gmail.com/

Notes:
    The reproducer is a short Python script. I have not posted it here; I
    can send it to the maintainers privately on request.
    
    Refusing ARPHRD_INFINIBAND in TUNSETLINK, as was done for the IEEE
    802.15.4, 6LoWPAN and MCTP types, would also stop this particular
    reproducer. I went with the IPoIB side because the parent check also
    covers devices that get the type some other way, such as a bonding
    master.

 drivers/infiniband/ulp/ipoib/ipoib_netlink.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/ipoib/ipoib_netlink.c b/drivers/infiniband/ulp/ipoib/ipoib_netlink.c
index 53db7c8191e3..ba53845b2c15 100644
--- a/drivers/infiniband/ulp/ipoib/ipoib_netlink.c
+++ b/drivers/infiniband/ulp/ipoib/ipoib_netlink.c
@@ -113,7 +113,8 @@ static int ipoib_new_child_link(struct net_device *dev,
 		return -EINVAL;
 
 	pdev = __dev_get_by_index(link_net, nla_get_u32(tb[IFLA_LINK]));
-	if (!pdev || pdev->type != ARPHRD_INFINIBAND)
+	if (!pdev || pdev->type != ARPHRD_INFINIBAND ||
+	    pdev->rtnl_link_ops != ipoib_get_link_ops())
 		return -ENODEV;
 
 	ppriv = ipoib_priv(pdev);

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.47.3

