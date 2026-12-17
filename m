Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533363;
	b=KHvNZLOmrq547jsOHDKaoB01djY9y6MWv8cwH4g23X7PnW9FEK1s5WFgMQrjIt+pYQBF
	 lFjnOwzFAzGljDqZNVo9GD1Wvu8HPo1RToXP9n7FvhpEasgBdc8G8a0dOX45Xr1d24wVb
	 3X2CnrH2LLa6Aw0O5AC3E/L2sAINGs4Qpv3zUJW6UYoKGHHEZ2+pOJ7X3+Zd+OUg6J1qv
	 JB/nGSnwYKFyDE3z7XSqyaKI88/qsGtmhlIUTeIcoy9v3JjVNnSTvgNcq+eysUGiH3MJM
	 jOUAsa3Ysr+QhRvpfiLWlgUYaxYqNwXwZcAK0fFGiadegsIrjBo1eK9x18yDxLMy9xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533363;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4bt9S7JPRV7qDvZLL3/PFexwUHwW8ZukAjnJ4H2Kocc=;
	b=h+kWKW3rzfeWyairL6Nu9AMmLAy78nIfdEw3XXkHVJ7uMyGspK3JehX4zWDeVHS5phV9
	 X83Cdlws3pVYo58NgKmZ5kxK0CTVoZmrxEyBSRMBpSHJbKyw+ZI5JGGWAFmhuLcev1vhi
	 P6MtUY8aSzEy+lLCkEYc1hE9twzwFsWkzUKuPfnmeaMR+YCSJutPtKsfoWowtLxPMFniA
	 uw364iVYiypG+GIogEHo6YeeOfkzRBA+Yz5kKPskD8uR1yqg/YuWib4VloJn56OXGaek0
	 ASdJ+qPN1bCZS0xsvItPiK5q9DQxGz2lLtADI3U4D4xwtHSuDhgraOtKezm3ksdpkBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g++8f1Vi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D4C606B7BD;
	Thu, 17 Dec 2026 18:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g++8f1Vi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797533363;
	b=qDnngYy6oYFygKzwD5X04SJR3ahwxAVfbCzbo6nZA3q4qTrAbpkFqgGWuq6kIPQrO7gw
	 2fmojMhh4L4g/od7gsB3lcXnJNEKzSlmwpKXsC8DtuMMLHsEdWTEJrZxMtxArq3BmY0WF
	 Mm5NMa78e/YSlvU4g4dqkjJmtWrYUPcDhe5WRUM0D0fyiuSjv74o3hLWLfBa2l/lx6Z9y
	 lqpL5BD0m9CYRN6jW99MmSKPfffGlvory2n0WezRQR5kEM3NAu67oaqS5MYnLfYsX1gue
	 TLRZuOyT7J0NhN8um+HDlXI6AShUQ0rXFtC7bGsOJMmYAbQcI+zOcRAIS4bwmfgdigQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533363;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4bt9S7JPRV7qDvZLL3/PFexwUHwW8ZukAjnJ4H2Kocc=;
	b=TQpX4ZgT/fiJv4P/TXe4bPJEbx9YvpfL56sit5crGMvEKhmm5DAIxInLjUFLOdb0dObB
	 hUynGVfhqNiLU9EP5TsHoRz24Y/bJEudV09JFTyV5GKaHylzcuu5T0IzFEFNwpwzS4FQ6
	 tIcDxF0q/E21owHV0PRhtasm/qo/ly41fWQRL76l40/bKyUGv5O8fXZDdq2SUkYEffIgQ
	 +ZauPbch+Jtc2sT/TIL3+AfRfxSWiR/1cxuoMvTxYaH7/DtWEqK2S8lswKhls0yHwMyCC
	 hERVMXPKKpARoloE4pf3M5OOF3yodlxaxJHXI6QUnNcWvKAFSowKJynhglZPrgc47bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E98F01F000DA;
	Thu, 17 Dec 2026 18:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533363;
	bh=4bt9S7JPRV7qDvZLL3/PFexwUHwW8ZukAjnJ4H2Kocc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=g++8f1Vim0hj70d1nPi2h+aXZpvgomzwq5P4T+J4G56wCRbQRBmpA5x2kvmEj2bbJ
	 GiJOZ/3PafWGYXZuBRlkDvQoVEASYsOGoyj/+ElotFtpe62FF4N3MR+ER++/5XCaHX
	 2dD6ed5kh/U/aBIXlDtGbqNomgi4w4AGwFxO6DROO/DZu3AobvfjH8C/WDmrIsWpAv
	 69L7nf+FXdA6rFpuAZX3I9q4lq7iwfVSV6W9wUypSjxcet1uuVHz057rxNTVh+Ob2X
	 UHwYm6Th+s6OBbmrqYzKT76cwvO3o7fSBlz4fk3gK+wdz/0yspb61ygq5hL62VXB/s
	 NqS1H6eiVPnLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 460774120C;
	Thu, 17 Dec 2026 18:49:19 +0000 (UTC)
From: Eric Davis via B4 Relay <devnull+eric.davis.broadcom.com@kernel.org>
Subject: [PATCH rdma-next v4 00/14] RDMA/core: Ultra Ethernet transport
 verbs
Date: Thu, 17 Dec 2026 10:48:58 -0800
Message-Id: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23PTQ7CIBAF4KsY1mIY6K8r72FctGWwmLQYaElN0
 7tLcaFtXLCYDN97MBOHVqMj58NMLHrttOnDkBwPpGmr/o5UyzATznjGSl7SEQeqa9oYi1QWHMs
 EVIopJ0E8LSo9xbQrsbKraI/TQG6flRvrBzbDmrZebrUbjH3FZg+RrCXAINmUeKCMVgyzsIMcQ
 FxqayrZmO4UTgz3/Jdv3+h54EUtszRRPBU5+8PFlwPbcRG4wBxzpVCG7+74sixvwGTTMUQBAAA
 =
X-Change-ID: 20260929-uet-ib-core-d82e941f5e52
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Margolin <mrgolin@amazon.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Eric Davis <eric.davis@broadcom.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797533358; l=10888;
 i=eric.davis@broadcom.com; s=20261014; h=from:subject:message-id;
 bh=miTdqCqHKtp5bCxC60hNepifGxucdGuAeX2qYCclQlM=;
 b=fU4JLddWMTzNkY1+a+U7jrwCDXbmraKYOmc+aiLMMPPUgAjL6M/EaU3SaWqP+FrBzL2j4wZup
 wmnXrc5iT/7ARdg6fPI31M73wOC74q/OghMSa2EFeOVIadHHL8u//tF
X-Developer-Key: i=eric.davis@broadcom.com; a=ed25519;
 pk=uy3oCTOYBipIPjryXGMynBmtPvbO6qN2FOrduzpiI4A=
X-Endpoint-Received: by B4 Relay for eric.davis@broadcom.com/20261014 with
 auth_id=1186
X-Original-From: Eric Davis <eric.davis@broadcom.com>
Reply-To: eric.davis@broadcom.com

Ultra Ethernet defines a reliable unconnected transport. A queue pair
sends to any peer in its job without a connection, incoming traffic is
demultiplexed on a JobID rather than on a connection, and what a device
orders is far weaker than IB or RoCE and varies between devices. None of
that has a home in the current uverbs ABI.

This series adds the generic half. The objects, methods, and attributes
any UET device implements. No driver is part of it, though two already
exist against this ABI. A reference device model that implements all of
it, and HPE's Slingshot driver implementing a large subset. That is the
argument for ib_core carrying this. What is device specific should come
from private interfaces per vendor.

The reliable unconnected (RU) queue pair type is not specific to UET.
EFA's SRD is another such transport, and was prototyped on v3. Jobs, job
keys and the UET queue pair number layout are UET's, on top of the QP
type. A device without jobs leaves out the job ops and reports
max_job_ids as 0, and a driver validates the queue pair numbers its
transport defines.

Patch 1 fixes mthca, whose memory regions are not zeroed although core
already relies on that.

Patch 2 widens the uverbs object key. The three new core objects would
otherwise leave drivers fewer object keys than mlx5 alone uses.

Patches 3-5 expose the transport. The two UET encapsulations as GID
types, the capabilities and limits a device advertises, and IB_QPT_RU
with its 32-bit queue pair number. Queue pairs in different jobs may
share a relative number, so restrack tracks an RU queue pair under an
ID of its own.

Patch 6 adds an ioctl to create an address handle, since the write()
command can't grow. Its first new attribute is an optional remote queue
pair number, for an RU peer named by both a network address and a queue
pair number. A device whose address handle is only the network address
can take the queue pair number per work request instead, which needs no
kernel change.

Patch 7 adds a query for what a queue pair type actually orders,
including completion order, and how it receives an RDMA write with
immediate.

Patch 8 adds jobs and job keys, the objects an unconnected transport
demultiplexes and authorizes on. A job is set up outside verbs. A
privileged launcher allocates it and exports it to a file descriptor,
which the job's unprivileged processes import.

Patches 9-11 let a queue pair be created ready to send, since a
transport with nothing to negotiate gains nothing from the modify
sequence. Patch 9 is a no-functional-change refactor pulling the
attribute copy out of modify_qp. Patch 10 lets create take those
attributes for any queue pair type a driver supports it for. Patch 11
adds the attributes a reliable unconnected transport needs.

Patches 12-14 cover memory registration with a job binding, a chosen
key, derived regions, 64-bit keys for devices whose keys do not fit
in 32 bits, and attaching a region to one queue pair so the network
reaches it only over that QP.

New attributes are optional, so existing userspace is unaffected and a
device without a feature reports it absent rather than failing. The
attributes that restrict access are sent mandatory by userspace, so a
kernel that does not know one refuses the request rather than creating
an object with less protection than was asked for.

Tested against a reference device implementing the ABI, and against rxe
to confirm nothing already upstream regressed. The userspace half is a
matching rdma-core series.

Signed-off-by: Eric Davis <eric.davis@broadcom.com>
---
Changes in v4:
- Rebase on rdma for-next
- New patch 1, zeroing mthca's memory regions
- Drop the NULL sets of the new ib_mr fields, and document that a driver
  returns a zeroed ib_mr (12, 13, 14)
- Report jobs by max_job_ids alone, IB_UVERBS_DEVICE_RU is the QP type
  (4)
- Track an RU QP under an allocated restrack ID, above the device's
  SMI/GSI IDs, so QPs in different jobs may share a relative QPN. Look
  up an LQPN among them too, returning -ENOTUNIQ if it isn't unique, and
  list them one by one in an SRQ dump (5)
- Move the UET QPN layout checks from core to the driver (5, 6, 8, 11)
- Replace AH_EX_CREATE with a generic AH_CREATE taking the remote QPN as
  an optional attribute and refusing reserved bytes, and move
  ib_uverbs_ah_attr_ex to the job patch (6, 8)
- Report send and receive completion order (7)
- Report the RDMA_ and ATOMIC_ order a plain order bit covers, keeping
  ATOMIC_ when its size is 0, and check a create against what the query
  reports (7, 11)
- Report the receive modes of an RDMA write with immediate, including
  completing without a posted receive, and let create select one (7, 11)
- Create any QP type ready to send when given the attributes, and refuse
  it where the driver can't. Without them a QP starts in RESET, RU
  included (10)
- Take Q_Key, SQ PSN and RNR retry in an RU QP's attributes, and refuse
  the current state in any QP's create attributes (10)
- Apply modify's address vector and port rules, and its mask filter, to
  the create attributes (10)
- Give a QP not selecting an immediate data mode the device's default,
  and refuse the receive-consuming mode where the device lacks it (11)
- Pass the receive-consuming mode to the driver as IMM_DATA_RQ, however
  it was asked for (11)
- Check the ordering a QP ends up with, taking the advertised value for
  a field not selected (11)
- Refuse a requested MR key of 0 from the patch that adds it (12)
- Require a driver attaching an MR to a QP to detach it too (14)
- Link to v3: https://patch.msgid.link/20261109-uet-ib-core-v3-0-3e7e7ffed2e9@broadcom.com

Changes in v3:
- Rebase on rdma for-next
- Never default RDMA-CM to a UET GID type (2)
- Refuse an RU QP whose number another QP on the device already has,
  until restrack keys RU QPs by more than their number (4)
- Call uverbs_finalize_uobj_create() in AH_EX_CREATE (5), JOB_ALLOC
  and JOB_IMPORT (7)
- Refuse reserved bits in a remote QPN (5, 7)
- Report only the semantics fields and bits uverbs defines, and refuse
  the driver QP type (6)
- Keep a job's address entries on its port, and refuse an import once
  the exporting context is gone (7)
- Release a queried address entry's sgid_attr when the query fails (7)
- Keep the early attr_mask check in ex_modify_qp (8)
- Refuse an RU QP on a device without RU support before any attribute
  is read, and test only the QP type in the create helpers (9, 10)
- Limit a modify of an RU QP to its create attributes, and auto-bind
  its counter on create (9)
- Check and copy only the QP semantics fields comp_mask selects (10)
- Refuse an ordering whose data-ordering size is given as 0 (10)
- Keep a derived region in its parent's job, and refuse a negative
  dma-buf fd (11)
- Order the attached MR's usecnt decrement after clearing attached_qp
  on QP destroy (13)
- Order the attach and detach usecnt updates before the MR's lock is
  released (13)
- Document driver duties for job lifetime, sgid_attr, JobID uniqueness,
  derived regions, rereg of 64-bit keys, unattached regions and QPN
  assignment (3, 4, 7, 11, 12, 13)
- Link to v2: https://patch.msgid.link/20261019-uet-ib-core-v2-0-8bd654f25370@broadcom.com

Changes in v2:
- Rebase on rdma for-next
- Refuse the write post_send and post_recv commands on an RU QP (4)
- Read the extended AH attribute with uverbs_copy_from_or_zero() (5, 7)
- Export a job as a uverbs FD object, import it through a raw fd, and
  drop the job revoke on device removal (7)
- Drop the job and job key flags attributes, none was defined (7)
- Require the address table size at job allocation and check each
  index against it (7)
- Use uverbs_finalize_uobj_create() in JKEY_CREATE and
  uverbs_copy_to_struct_or_zero() in JOB_ADDR_QUERY (7)
- Drop IS_ERR() checks on mandatory handles (5, 7)
- Simplify the REG_MR optional attribute handling (11, 12)
- Reword the commit messages of patches 1 and 6
- Link to v1: https://patch.msgid.link/20261014-uet-ib-core-v1-0-a0e626117113@broadcom.com

---
Eric Davis (14):
      RDMA/mthca: zero the MR allocations
      RDMA/core: widen the uverbs object key
      RDMA/core: add the UET GID types
      RDMA/core: report the reliable unconnected device capabilities
      RDMA/core: add the reliable unconnected queue pair type
      RDMA/core: extended address handle attributes
      RDMA/core: query the semantics a queue pair type guarantees
      RDMA/core: job and job key objects
      RDMA/uverbs: factor out the queue pair attribute copy
      RDMA/core: create a queue pair ready to send
      RDMA/core: queue pair attributes for unconnected transports
      RDMA/core: extended memory registration
      RDMA/core: 64-bit memory keys
      RDMA/core: attach a memory region to a queue pair

 drivers/infiniband/core/Makefile                  |   3 +-
 drivers/infiniband/core/cache.c                   |  12 +-
 drivers/infiniband/core/cma.c                     |  12 +-
 drivers/infiniband/core/counters.c                |  27 +-
 drivers/infiniband/core/device.c                  |  16 +-
 drivers/infiniband/core/nldev.c                   |  63 ++-
 drivers/infiniband/core/rdma_core.h               |   2 +
 drivers/infiniband/core/restrack.c                | 104 ++++
 drivers/infiniband/core/restrack.h                |   6 +
 drivers/infiniband/core/roce_gid_mgmt.c           |   6 +-
 drivers/infiniband/core/user_mad.c                |   4 +-
 drivers/infiniband/core/uverbs.h                  |  98 ++++
 drivers/infiniband/core/uverbs_cmd.c              | 272 +++++----
 drivers/infiniband/core/uverbs_std_types.c        |  78 ++-
 drivers/infiniband/core/uverbs_std_types_device.c |  77 ++-
 drivers/infiniband/core/uverbs_std_types_job.c    | 645 ++++++++++++++++++++++
 drivers/infiniband/core/uverbs_std_types_mr.c     | 229 +++++++-
 drivers/infiniband/core/uverbs_std_types_qp.c     | 393 ++++++++++++-
 drivers/infiniband/core/uverbs_uapi.c             |   2 +
 drivers/infiniband/core/verbs.c                   | 115 +++-
 drivers/infiniband/hw/mthca/mthca_provider.c      |   4 +-
 include/rdma/ib_verbs.h                           | 247 ++++++++-
 include/rdma/restrack.h                           |   8 +
 include/rdma/uverbs_ioctl.h                       |   6 +-
 include/uapi/rdma/ib_user_ioctl_cmds.h            | 116 ++++
 include/uapi/rdma/ib_user_ioctl_verbs.h           | 119 ++++
 include/uapi/rdma/ib_user_verbs.h                 |  27 +
 27 files changed, 2519 insertions(+), 172 deletions(-)
---
base-commit: 54d968ac9ab784aa537ba93b7732b1010904700e
change-id: 20260929-uet-ib-core-d82e941f5e52

Best regards,
--  
Eric Davis <eric.davis@broadcom.com>


