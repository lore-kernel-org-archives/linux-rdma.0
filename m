Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302975;
	b=X6kItGQ/fSM1lYpMMwdxQOWZyNaw9SAVbGaXeUyi0gnXTvN3UodHvB7oMM3ClBwBx/Z1
	 vvbNnq7uZYa7BcPAUHTVYlvvwPzimjNIXmwo2GQlgSx7+q2Swnk7kFpkCnyF1lW/CcXCm
	 1mBp7KQsSZ9pR+d+zppYur6oOjdw5V6LsUoZKVhFjU/dLrEiMfDjGYog4dmjyod3jufP/
	 yYjryiwgADhIGNVF8z632Lup7zMxODG15sex6txSFVMwFjlO/MD+2HyoU4sPDl54/D/HC
	 6fftdc6OiopPnqsL0NH20hQzNye5mw0zDSe6lRIAGxVuifvT8Isjn9/OOslLiDnQwiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Zmail-LocalSMTP:X-Zmail-RealSender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-ZMAIL-USEORIGINALEMLTOOUTBOUND:Content-Transfer-Encoding:X-MAIL:
	 X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=Mqhu5J5cFHiXOuy16p55y9Oi29tjnIoFaxugii/BC+4=;
	b=PstCUWfFPTk1u9nC+19RM8Ork10Lf4KqPVZY0Km9n+XWan0UgLvNFtlNs9g9sYj5VhKf
	 Yx59ZXc+1K9cltLuf+EhvoWXUkstiytAYm2YANhTJhyqZTxsuH4X+ytvNdGpx3VOxsY5i
	 gQm03ONkAUu1o0iJxqN8ZfGmTxIjje2HCJ3yDLy3L5yAxmiHao33qoXtCQkjpoJtvrn+Y
	 z0IB2mLcGy7qM+j3Cpg7faZUqYFza9Q4xFrsKtr4xKzOu86XfR7Qq62yytgtGJsTZzfCY
	 arnM/tH8FBLkC4CZ3EAkWPrvbPSAgK5I6T9/dFmnEtxNgKcAocSfOh1DI6aiKfxM8Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=OK1dF2Vu;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60AC606A322;
	Thu,  3 Dec 2026 13:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B60AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=OK1dF2Vu
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgFCt3S8wz5BNRx;
	Thu, 03 Dec 2026 21:02:50 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796302970;
	bh=b3uoJ9+gHfk0y74mLQ92dZkqfd6JiF7jjlqT3AEYNAY=;
	h=From:To:Cc:Subject:Date;
	b=OK1dF2VusgMQHXVDhX/UQcoLQNXR44FVe9zSYyHMXiNMPjGrTc5NLvNDnIopVb51u
	 LP3rOonXZartLqy7TJX5RlkYkbIbmdVHnlE0ee+FqQWr2EybVGMCZQdgIZE+mRdI+f
	 fkmwk7K2/kQjSN3XRIZopDR6lmo86mYtGG6UoKel8S5VqKdpuGPS7dEf3Bvfm3no1z
	 y6s1BEPv5KbaU2mQx1QL61FnvP6Mu3tyEJCXeugq73xHIEjhzFKWHqkVlWGT8NWYDb
	 YXiwhpniaq2A9Hn4Y7edWxV0WBXvr0ZGeOMF/m8BRgNW1M8GxCeebNxUg75uVugvVj
	 gC3LAeHNe3mjw==
Received: from szxlzmapp03.zte.com.cn ([10.5.231.207])
	by mse-fl2.zte.com.cn with SMTP id 6B3D2dZT077278;
	Thu, 3 Dec 2026 21:02:39 +0800 (+08)
	(envelope-from zhang.yanze@zte.com.cn)
Received: from localhost.localdomain (unknown [192.168.6.15])
	by smtp (Zmail) with SMTP;
	Thu, 3 Dec 2026 21:02:42 +0800
X-Zmail-TransId: 3e816b116860034-8594a
X-Zmail-LocalSMTP: 1
X-Zmail-RealSender: zhang.yanze@zte.com.cn
From: Yanze Zhang <zhang.yanze@zte.com.cn>
To: jgg@ziepe.ca, leon@kernel.org, julianbraha@gmail.com,
        huangjunxian6@hisilicon.com, yanjun.zhu@linux.dev
Cc: Markus.Elfring@web.de, lkp@intel.com, linux-kernel@vger.kernel.org,
        linux-rdma@vger.kernel.org, wei.quan@zte.com.cn,
        han.junyang@zte.com.cn, ran.ming@zte.com.cn, han.chengfei@zte.com.cn,
        zhang.yanze@zte.com.cn
Subject: [PATCH rdma v10 0/7] Add ZTE DingHai Ethernet Protocol Driver for RDMA
Date: Thu,  3 Dec 2026 20:49:21 +0800
Message-ID: <20261203124928.48716-1-zhang.yanze@zte.com.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
Content-Transfer-Encoding: 8bit
X-MAIL:mse-fl2.zte.com.cn 6B3D2dZT077278
X-TLS: YES
X-ENVELOPE-SENDER: zhang.yanze@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 21:02:50 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B11687A.000/4jgFCt3S8wz5BNRx

The ZTE DingHai (ZXDH) RDMA driver provides RoCEv2 support for ZTE DingHai
network adapters. It binds to the auxiliary device that the DingHai
Ethernet PF driver creates.

The PF driver is being merged through net-next: the first batch, which
introduces the DINGHAI and DINGHAI_PF Kconfig symbols and the
"dinghai10e" PF driver, is already in net-next [1], and the following
batches are still under review [2]. The patch that creates the auxiliary
device has not been posted yet, so this series is posted ahead of it for
review, and the driver does not probe on the upstream baseline until it
lands. The series is based on an rdma/for-next baseline that contains the
first batch, so "depends on DINGHAI_PF" resolves. The driver matches the
auxiliary device by name only, so it cannot bind to an unrelated PCI
function.

This series covers the device registration, the device and port queries,
the user context, the protection domains and the mapping of the doorbell
areas. The queue pair and completion queue data path is not part of it and
follows separately. Protection domains that the kernel allocates are not
supported either, because the driver does not provide the memory
registration of the core yet.

Tool use: an AI coding assistant was used to fold the review feedback
into the patches that introduced the affected code, to write the commit
messages and to write this cover letter. The review of the previous
versions was done with the Sashiko AI code review tool, whose input was
the review threads of the previous versions in this archive. The assistant
was asked to fold the review findings back into the patch that introduced
the affected code, to drop the code that the review found unused, and to
keep every commit of the series building on its own. The changes that the
tools suggested were verified by hand before they were applied. Every
change was reviewed by the submitter, who takes responsibility for it as
for any other patch.

Testing: every commit of the series was built on its own, so that the
series stays bisectable. The build was tested with CONFIG_DINGHAI_PF=y,
and the Kconfig dependency was verified: with DINGHAI_PF disabled, the
driver is not built at all. The series was probed on DingHai hardware,
with 'rdma link' / 'ibv_devinfo' enumerating the device. That testing was
done with a PF driver that already creates the auxiliary device, because
the baseline this series is based on has only the first batch, which does
not create it yet.

Two findings from an earlier review are not addressed by a code change.
An __iomem annotation on mem_rsrc is moot, since it is plain vzalloc'd
memory rather than a BAR mapping. Replacing the resource bitmaps with
XArray or IDA is a cleanup that does not change behaviour and will follow
separately. Neither of them affects probe/remove or the verbs that are
implemented here.

One review finding of the last round is deliberately not taken:

 - The structures of the auxiliary device are still in the private
   header of this driver. The DingHai PF driver does not create the
   auxiliary device yet, so the shared header between the two drivers
   will follow with the PF driver patch.

---
Changes in v10:
- Rebased on v9, onto a newer rdma/for-next baseline.
- The auxiliary driver is registered with module_auxiliary_driver(),
  instead of open coded init and exit functions (Sashiko on v8 and v9).
- Link to v9: https://lore.kernel.org/linux-rdma/20261103125654.2707069-1-zhang.yanze@zte.com.cn/

Changes in v9:
- The Kconfig depends on DINGHAI_PF instead of DINGHAI, because DINGHAI
  is only the boolean vendor guard and the PF driver is the one that
  creates the auxiliary device (Zhu Yanjun on v3).
- The declarations that were added and removed again within the series
  are gone, the auxiliary device names are used directly instead of
  macros, and so are the queue pair, completion queue and shared receive
  queue tables that were reserved in the resource memory but never used
  (Leon Romanovsky on v2, Sashiko on v8).
- The patches that introduced a piece of code now introduce it in its
  final form, so that the later patches only add to it and no patch
  rewrites what an earlier patch has added.
- The MTU is converted with ib_mtu_int_to_enum() of the core instead of
  a private copy of the same conversion (Sashiko on v8).
- The uverbs requests are validated with ib_copy_validate_udata_in() and
  the responses are copied with ib_respond_udata(), so that a truncated
  request is rejected and the trailing bytes of the response are zeroed
  (Sashiko on v8).
- The error messages that the user space can trigger are rate limited
  (Sashiko on v8).
- The MAINTAINERS entry covers the uapi header as well.
- Link to v8: https://lore.kernel.org/linux-rdma/20261102082026.2645777-1-zhang.yanze@zte.com.cn/

Changes in v8:
- The 8K index counter array is released with a cleared pointer on the
  probe error path, so that the dealloc hook does not free the same
  allocation twice.
- The number of completion vectors is no longer reported as zero.
- The driver info is read with the rtnl lock held unconditionally,
  because rtnl_is_locked() does not tell whether the current task holds
  it.
- The unused handler and name lists are gone.
- The device and port query operations moved ahead of the probe path,
  because ib_register_device() calls the query callbacks without
  checking them for NULL.
- Link to v7: https://lore.kernel.org/linux-rdma/20261027021119.2325798-1-zhang.yanze@zte.com.cn/

Changes in v7:
- Patch 2/7: the uapi header is tagged with the Linux-syscall-note SPDX
  identifier, which headers_install requires for a header that is
  installed to userspace.
- Patch 3/7: the name buffer length is passed to zxdh_get_del_rdma_name()
  and zxdh_free_rsrc() uses guard(spinlock_irqsave).
- Patch 4/7: zrdma_main.c is kept in place, because v6 removed it in the
  middle of the series, which broke both bisection and the build of that
  single commit.
- Patch 5/7: the device ops are installed right after ib_alloc_device(),
  so that the dealloc_driver hook is in place before any resource is
  taken.
- Patch 6/7: the SRQ doorbell offset is reported like the SQ and CQ
  doorbells, and the SRQ mapping covers the whole doorbell area on 16K
  and 64K page systems. The size handed to userspace is the very same
  length that is registered, otherwise rdma_user_mmap_entry_get()
  rejects the mmap.
- Patch 7/7: query_device() accepts a NULL udata, which is how the core
  calls it during registration; the number of send and receive SGEs is
  reported; the firmware version is parsed as unsigned values; the
  driver info is read with rtnl held; the port speed comes from
  ib_get_eth_speed() instead of a cached value that goes stale on a link
  change; the immutable port information is filled in directly, so that
  it does not depend on the port query running during the registration;
  the port number is passed to rdma_protocol_roce() instead of being
  hard coded; the query_gid callback is dropped, as the RoCE GID cache is
  owned by the core.
- Link to v6: https://lore.kernel.org/linux-rdma/20261024071539.2182864-1-zhang.yanze@zte.com.cn/

Changes in v6:
- Patch 1/7: the ineffective .driver.name indirection in
  auxiliary_driver is dropped.
- Patch 2/7: ZXDH_RDMA_TOOL_SHOW_RES_MAP is dropped, as bit 5 collides
  with ZXDH_RDMA_TOOL_CFG_DEV_PARAM; zrdma_abi.h moves to
  include/uapi/rdma/ and includes <linux/types.h>, so that userspace can
  use the ABI directly.
- Patch 5/7: .dealloc_driver is used for the probe/remove cleanup, the
  duplicate ib_register_device retry is dropped, the handler is published
  only after ib_register_device() succeeds, the common_func() result is
  taken as int, so that a negative errno is not mistaken for a
  capability, and max_ceqs is guarded against msix_count == 0.
- Patch 6/7: kvfree is used for the vzalloc'd regions, the PD allocation
  warning is rate limited, and the page-offset mask is applied to
  srq_db_bar_off like the SQ/CQ doorbells.
- Patch 7/7: rtnl_trylock is used when walking the bond's lower
  devices, the ethtool_ops NULL guard is added, sys_image_guid is built
  with addrconf_addr_eui48(), and extract_version() handles both the
  "E310-V25.30.103.01" and the "<ver> (<vendor>)" layouts.
- Link to v5: https://lore.kernel.org/linux-rdma/20260811093740.2607476-1-zhang.yanze@zte.com.cn/

Changes in v5:
- The driver is split into seven smaller, logically independent patches,
  each of them below 300 lines and independently compilable, as Leon
  Romanovsky asked for.
- The driver registers with a valid driver_id, so that it is functional
  and loads without errors, as Leon Romanovsky asked for.
- The Kconfig depends on PCI and NETDEVICES and selects AUXILIARY_BUS,
  as Zhu Yanjun suggested.
- The build error for the incomplete type 'struct msix_entry' is fixed
  by including <linux/msi.h> (kernel test robot).
- The unused defines, functions and dead code paths are removed, and all
  new files follow the kernel coding style (checkpatch.pl --strict).
- Link to v4: https://lore.kernel.org/linux-rdma/20260704082640.664061-1-zhang.yanze@zte.com.cn/

Changes in v4:
- Fixed Kconfig help text indentation (Julian Braha).
- Self-correction: Updated SPDX license tag and fixed Makefile
  indentation to strictly follow subsystem standards.
- Link to v3: https://lore.kernel.org/linux-rdma/20260702122256.569952-1-zhang.yanze@zte.com.cn/

Changes in v3:
- Fixed missing handle release in zxdh_remove() as pointed out by Junxian
  on v1.
- Removed outdated reference to "auxiliary bus following hns pattern" from
  cover letter description.
- Addressed Junxian's indentation concern on v1: verified code against
  checkpatch.pl --strict and confirmed 8-character indentation is used
  throughout.
- Link to v2: https://lore.kernel.org/linux-rdma/20260626165050955lBuUhmj0yLn5xCsQ-tbx4@zte.com.cn/

Changes in v2:
- Removed redundant 'depends on INFINIBAND' from Kconfig as it is already
  wrapped by the parent if-block (Julian Braha, v1 review).
- Link to v1: https://lore.kernel.org/linux-rdma/202606241644572798vwNbZEAtt3c2IHcJUtCs@zte.com.cn/

[1] https://lore.kernel.org/netdev/178598040988.599522.8462097247667886071.git-patchwork-notify@kernel.org/
[2] https://lore.kernel.org/netdev/20261202232355597yBiJHMO2VzCQQD_sJdWdV@zte.com.cn/
---

Yanze Zhang (7):
  RDMA/zrdma: Add build infrastructure and module skeleton
  RDMA/zrdma: Add core data structures and ABI definitions
  RDMA/zrdma: Add internal headers and hardware register definitions
  RDMA/zrdma: Add hardware resource initialization and verbs skeleton
  RDMA/zrdma: Implement device and port query operations
  RDMA/zrdma: Add device probe and remove logic
  RDMA/zrdma: Implement context, PD, and mmap operations

 MAINTAINERS                               |   7 +
 drivers/infiniband/Kconfig                |   1 +
 drivers/infiniband/hw/Makefile            |   1 +
 drivers/infiniband/hw/zrdma/Kconfig       |  11 +
 drivers/infiniband/hw/zrdma/Makefile      |   7 +
 drivers/infiniband/hw/zrdma/zrdma_ctrl.h  |  20 +
 drivers/infiniband/hw/zrdma/zrdma_defs.h  |  19 +
 drivers/infiniband/hw/zrdma/zrdma_hw.c    | 118 ++++
 drivers/infiniband/hw/zrdma/zrdma_hw.h    |  21 +
 drivers/infiniband/hw/zrdma/zrdma_main.c  | 212 ++++++
 drivers/infiniband/hw/zrdma/zrdma_main.h  | 177 +++++
 drivers/infiniband/hw/zrdma/zrdma_type.h  |  92 +++
 drivers/infiniband/hw/zrdma/zrdma_verbs.c | 757 ++++++++++++++++++++++
 drivers/infiniband/hw/zrdma/zrdma_verbs.h | 119 ++++
 include/uapi/rdma/ib_user_ioctl_verbs.h   |   1 +
 include/uapi/rdma/zrdma_abi.h             | 114 ++++
 16 files changed, 1677 insertions(+)
 create mode 100644 drivers/infiniband/hw/zrdma/Kconfig
 create mode 100644 drivers/infiniband/hw/zrdma/Makefile
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_ctrl.h
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_defs.h
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_hw.c
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_hw.h
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_main.c
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_main.h
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_type.h
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_verbs.c
 create mode 100644 drivers/infiniband/hw/zrdma/zrdma_verbs.h
 create mode 100644 include/uapi/rdma/zrdma_abi.h


base-commit: a8671ee9bde18105775c2307bc71b0933bd24ed4
-- 
2.43.5

