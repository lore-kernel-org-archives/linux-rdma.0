Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923568;
	b=XN8j5Qev1UxhgJr++QiY4Fc8j52IldPYdJWPEqNDNTgKCOierXycwH9Rnyk0VWNnqh19
	 UpybNcxIvBUFWBrATAG5gV342CaCR+1ovpRqdaTy1D0oJVr9AaDgh+zH+ghk2qUFRJMIZ
	 GOy9X0RlOWRSbp0sX5jmrYwC7iaot/FVq3Rv1tAs/Z161EPbf4Q74BRHafZubOAPvyY/y
	 K1nb/UhV9/RlR1pe3TaTL8aMntZYJ0SvS03Z3Dr29Rho0N+ixEenEDAXJJGw1GN5i5Bv2
	 hm+HoBrxqWH8romsHZTv7VDFMR3cTMhuGfBHk+NH/wGbzKsik32GIG11zttQNYdB8+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923568;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qXNjQZFxHXwWJ7FBCoCtUMmrPki94H/crbh+AvPr4Ec=;
	b=wfUvPrLKQbV63GbMpy/bLbK3azlLOEbDMUG94/QCBVXIrFJqwFN20NSTy7QiJm0P0mEz
	 TJK0cV5pCFTKP348HUxmSD1+XK8okAvR4aHs+qfxMYwLPz8BhmDwkxyuztJ1Dl5ExoEGG
	 RQ2xpoOsM/cIVWAPMHJSFI8GEvpwnWbpgd0RdJrppRlyyFy3dIr6Td+wkk60zVKRqfc8s
	 OFST1fXOEcrqvFUEfzSBxoEdgDMtVTtb1H9T071C/xHz8uBn8FVZNf3VxIYMLhFeo4w0/
	 dmdQbPeuNpwdbXMqfEv2NH1jqGBP1P+wNm5rDKVdO4VDxcgjAQqi035dJktCbS4LT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EexlmhXf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186E3606A31A;
	Tue, 22 Dec 2026 07:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EexlmhXf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5B61F000DA;
	Tue, 22 Dec 2026 07:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797923567;
	bh=qXNjQZFxHXwWJ7FBCoCtUMmrPki94H/crbh+AvPr4Ec=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=EexlmhXf+vvc4Fr7A7i2ErRdYkwy51UrnRKW/VEZ1Cl2dvwA0vbaL9LhnnXcUC4db
	 XrzA/JtW9qIgLYe/MMTsAxcWK2Fzqik+ckkas5uPzwJuNRInDtOy+XLOnfR/LLzDYQ
	 nHFgRJjHH9x/mQfN3XvD+YempY+0jLHuY81FP0iMcI09x1v2z2cVHRHSqrh3EjK7+U
	 Mc+9n9WKUdcjPFdgYHhr2plTUn2ymivwKuETI3ekjx9kSE9iBDoxUWeUK6SNkTgkuf
	 RBO8fJZA4JvP7Bbe6kzoZt/8cJXHE5ezzkRvhU8rRJSdFFGlXa9iVb00sIxV5XIkuH
	 k1UQM+LJVV92A==
Message-ID: <0efb18cd-f745-48e1-a569-57f84e144bca@kernel.org>
Date: Tue, 22 Dec 2026 15:12:41 +0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org
Subject: Re: [syzbot] [rdma?] [f2fs?] memory leak in radix_tree_insert (3)
To: syzbot <syzbot+d60be66dd00b4490fa96@syzkaller.appspotmail.com>,
 edwards@nvidia.com, hemanth.selam@gmail.com, jaegeuk@kernel.org,
 jgg@ziepe.ca, kartikey406@gmail.com, leon@kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, michael.j.ruhl@intel.com, mrgolin@amazon.com,
 syzkaller-bugs@googlegroups.com, yishaih@nvidia.com
References: <6aed92ff.a716b02e.a4a62.0000.GAE@google.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <6aed92ff.a716b02e.a4a62.0000.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

#syz set subsystems: rdma

On 11/6/26 16:42, syzbot wrote:
> syzbot has found a reproducer for the following issue on:
> 
> HEAD commit:    d68ce4e71248 Merge tag 'mm-core-7.4-rc2' of git://git.kern..
> git tree:       git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
> console output: https://syzkaller.appspot.com/x/log.txt?x=1781772d580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=4361b1bb937ae1c4
> dashboard link: https://syzkaller.appspot.com/bug?extid=d60be66dd00b4490fa96
> compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
> C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=169572fd580000
> 
> AI-generated root cause summary:
> In lib/radix-tree.c:__radix_tree_create(), intermediate radix_tree_node
> (xa_node) structures are allocated and linked into parent slots as the function
> descends through tree levels (shift -= RADIX_TREE_MAP_SHIFT). If a subsequent
> node allocation fails with -ENOMEM before reaching the leaf slot,
> __radix_tree_create() returns the error immediately without unwinding or
> deleting the newly allocated empty intermediate nodes. Consequently, slot-based
> iterators such as radix_tree_for_each_slot() used during cleanup (e.g. in
> uverbs_destroy_api() -> uapi_remove_range()) never encounter the empty nodes
> (which have count == 0), causing those radix_tree_node objects to leak when the
> containing object is destroyed.
> 
> full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=d60be66dd00b4490fa96
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+d60be66dd00b4490fa96@syzkaller.appspotmail.com
> 
> BUG: memory leak
> unreferenced object 0xffff8881102cb918 (size 576):
>   comm "syz.1.20", pid 6842, jiffies 4294945826
>   hex dump (first 32 bytes):
>     0c 00 01 00 00 00 00 00 00 00 00 00 00 00 00 00  ................
>     00 ef c5 11 81 88 ff ff 30 b9 2c 10 81 88 ff ff  ........0.,.....
>   backtrace (crc c4ea6eb8):
>     kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
>     slab_post_alloc_hook mm/slub.c:4733 [inline]
>     slab_alloc_node mm/slub.c:5033 [inline]
>     kmem_cache_alloc_noprof+0x35b/0x3e0 mm/slub.c:5047
>     radix_tree_node_alloc.constprop.0+0x81/0x1a0 lib/radix-tree.c:276
>     __radix_tree_create lib/radix-tree.c:624 [inline]
>     radix_tree_insert+0x140/0x390 lib/radix-tree.c:712
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:27 [inline]
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:16 [inline]
>     uapi_add_get_elm+0x61/0x140 drivers/infiniband/core/uverbs_uapi.c:41
>     uapi_merge_obj_tree drivers/infiniband/core/uverbs_uapi.c:178 [inline]
>     uapi_merge_def+0x4c4/0xb60 drivers/infiniband/core/uverbs_uapi.c:297
>     uapi_merge_def+0xf0/0xb60 drivers/infiniband/core/uverbs_uapi.c:286
>     uverbs_alloc_api+0x85/0xc50 drivers/infiniband/core/uverbs_uapi.c:659
>     ib_uverbs_create_uapi drivers/infiniband/core/uverbs_main.c:1140 [inline]
>     ib_uverbs_add_one+0x1b1/0x350 drivers/infiniband/core/uverbs_main.c:1196
>     add_client_context+0x290/0x480 drivers/infiniband/core/device.c:755
>     enable_device_and_get+0x106/0x250 drivers/infiniband/core/device.c:1375
>     ib_register_device drivers/infiniband/core/device.c:1503 [inline]
>     ib_register_device+0x4fe/0x7f0 drivers/infiniband/core/device.c:1441
>     siw_device_register drivers/infiniband/sw/siw/siw_main.c:71 [inline]
>     siw_newlink drivers/infiniband/sw/siw/siw_main.c:433 [inline]
>     siw_newlink+0x36a/0x3f0 drivers/infiniband/sw/siw/siw_main.c:415
>     nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1859
>     rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
>     rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
>     netlink_unicast_kernel net/netlink/af_netlink.c:1335 [inline]
>     netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1361
> 
> BUG: memory leak
> unreferenced object 0xffff88811021f488 (size 576):
>   comm "syz.1.20", pid 6842, jiffies 4294945826
>   hex dump (first 32 bytes):
>     06 09 00 00 00 00 00 00 18 b9 2c 10 81 88 ff ff  ..........,.....
>     00 ef c5 11 81 88 ff ff a0 f4 21 10 81 88 ff ff  ..........!.....
>   backtrace (crc 8219f7d7):
>     kmemleak_alloc_recursive include/linux/kmemleak.h:44 [inline]
>     slab_post_alloc_hook mm/slub.c:4733 [inline]
>     slab_alloc_node mm/slub.c:5033 [inline]
>     kmem_cache_alloc_noprof+0x35b/0x3e0 mm/slub.c:5047
>     radix_tree_node_alloc.constprop.0+0x81/0x1a0 lib/radix-tree.c:276
>     __radix_tree_create lib/radix-tree.c:624 [inline]
>     radix_tree_insert+0x140/0x390 lib/radix-tree.c:712
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:27 [inline]
>     uapi_add_elm drivers/infiniband/core/uverbs_uapi.c:16 [inline]
>     uapi_add_get_elm+0x61/0x140 drivers/infiniband/core/uverbs_uapi.c:41
>     uapi_merge_obj_tree drivers/infiniband/core/uverbs_uapi.c:178 [inline]
>     uapi_merge_def+0x4c4/0xb60 drivers/infiniband/core/uverbs_uapi.c:297
>     uapi_merge_def+0xf0/0xb60 drivers/infiniband/core/uverbs_uapi.c:286
>     uverbs_alloc_api+0x85/0xc50 drivers/infiniband/core/uverbs_uapi.c:659
>     ib_uverbs_create_uapi drivers/infiniband/core/uverbs_main.c:1140 [inline]
>     ib_uverbs_add_one+0x1b1/0x350 drivers/infiniband/core/uverbs_main.c:1196
>     add_client_context+0x290/0x480 drivers/infiniband/core/device.c:755
>     enable_device_and_get+0x106/0x250 drivers/infiniband/core/device.c:1375
>     ib_register_device drivers/infiniband/core/device.c:1503 [inline]
>     ib_register_device+0x4fe/0x7f0 drivers/infiniband/core/device.c:1441
>     siw_device_register drivers/infiniband/sw/siw/siw_main.c:71 [inline]
>     siw_newlink drivers/infiniband/sw/siw/siw_main.c:433 [inline]
>     siw_newlink+0x36a/0x3f0 drivers/infiniband/sw/siw/siw_main.c:415
>     nldev_newlink+0x26f/0x3e0 drivers/infiniband/core/nldev.c:1859
>     rdma_nl_rcv_msg+0x1ad/0x2d0 drivers/infiniband/core/netlink.c:195
>     rdma_nl_rcv_skb.constprop.0.isra.0+0x175/0x1f0 drivers/infiniband/core/netlink.c:239
>     netlink_unicast_kernel net/netlink/af_netlink.c:1335 [inline]
>     netlink_unicast+0x3e0/0x530 net/netlink/af_netlink.c:1361
> 
> connection error: failed to recv *flatrpc.ExecutorMessageRawT: EOF
> 
> 
> ---
> If you want syzbot to run the reproducer, reply with:
> #syz test: git://repo/address.git branch-or-commit-hash
> If you attach or paste a git patch, syzbot will apply it before testing.

