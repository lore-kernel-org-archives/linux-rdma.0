Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527381;
	b=UgybdusAXLziCvFqfQ+jpft0OUcCvytaF52SU7nHl6wscBrdQdGJDkJXWHBu/Y+BX0fe
	 2yMa39NmJS11lgipNzTsF9/5Ko4SFjIIBRsbohavYw06eMgbnLt0m0UU0MelaoOvAKnmD
	 9hGylPNTZ/95mtT4P8QKrSwDnWCdYMWVakQ6gwFpkScSLehx7T6ls2n2k+BwXQ3yBVRDh
	 LKk8caKNCttr6HHIb7Xl5N0TJ04GBbqDwgIt7W8RKRZZ3zAcpqWJK0tqJLlrTUtCarleE
	 5pBccmxg1qh8Fs379YKLWkD8IGwo2n9dRbYsMag5Hc32r08X3wCkwre6HHJ8gy6FOfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MqbFG8sLDN6vrvHcFzXyHm5mRrxfbmlRvmfp7IE1Qe0=;
	b=sIadd8qXJKWFi1F6OJxIr4FbsYj2Jpb0qB63TVZlkPT4BrhArk3vcp1bL7MT4AP0YoJ1
	 salv46sjM1Z7dmU/KdfJUYeBLSMRrYHv+0a8STDj7njqot+qQuiSCIMCkKbaA4rDNAHo/
	 Pp+OnzGb+BoTKXOxvHj4pDSsjhKfFqGfYPPGH4ZEixSm/obmVlP8HoVXcrIbxSe+o0nkQ
	 DAYoVr5f54YOw5qJydMSTp6BvKPNRwmlU2rpptJhkBsvjNjIlXjnJKjvvQmSKzTJfdmqU
	 +buZUMLE3KsH/sdZvcOu7dMJijjVUbaNIxX9fOCsn+COwDjlCH1FzB6y88ISntL0elg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HtpxR5j/";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07E30606A31F
	for <linux-rdma@vger.kernel.org>; Sun,  6 Dec 2026 03:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07E30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HtpxR5j/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796527380; x=1828063380;
  h=date:from:to:cc:subject:message-id;
  bh=MqbFG8sLDN6vrvHcFzXyHm5mRrxfbmlRvmfp7IE1Qe0=;
  b=HtpxR5j/cDs6WR89qcCN4zRcBxQkurp/5BW0M4ThJbOVwt8Zv0FcifNS
   uNr6AQLRamwLYP2IIRhbwAXY/X9K/h6r3iAQGDlvW+gstMnt7sV4iKN3W
   yeLjUSYQF9iiZfRR/7DLdwyPP/xGBGTchuujSuvTYi4CdyNpMS2oIe4h8
   LKQ94dKN0/FLl43oB1psWEakKwRIX86a+b1t7CS8depZysdvAeK9H315U
   YESQAmMvO7oL+LuO9/8HQmTc7pOwKVKoYrCmtbShQKzFwjwmU1xrkBeSj
   g+rd+wQaA1KpactbJs0bDkHd8jXBDMLXlDvmTd8/9fRCtb/BMQBq6j2kC
   A==;
X-CSE-ConnectionGUID: NLJc7kFPSaKDsgYEJTWW0w==
X-CSE-MsgGUID: UGVe6M3QQCKef6fLmGuM9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5440529"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5440529"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 19:22:59 -0800
X-CSE-ConnectionGUID: XNJLVJIASoSb6aAL0SWa0A==
X-CSE-MsgGUID: G5UdNHiIR+iqxJmlupPP7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14500543"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 05 Dec 2026 19:22:58 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xa2pz-00000001nN3-0tAL;
	Sun, 06 Dec 2026 03:22:55 +0000
Date: Sun, 06 Dec 2026 11:22:40 +0800
From: kernel test robot <lkp@intel.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Doug Ledford <dledford@redhat.com>,
 Jason Gunthorpe <jgg+lists@ziepe.ca>, linux-rdma@vger.kernel.org
Subject: [rdma:wip:leon-for-next] BUILD SUCCESS
 1d51d64fd95d2ae784474bb524241395dfa9935f
Message-ID: <20261206112240.tUD4j8dB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git wip/leon-for-next
branch HEAD: 1d51d64fd95d2ae784474bb524241395dfa9935f  RDMA/irdma: do not acquire zero-reference listeners

elapsed time: 2923m

configs tested: 141
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha        randconfig-2000-20261204    gcc-8.5.0
alpha        randconfig-2001-20261204    gcc-8.5.0
alpha        randconfig-2200-20261204    gcc-8.5.0  smatch
alpha       randconfig-r2107-20261204    gcc-8.5.0  cocci
arc          randconfig-2000-20261204    gcc-15.3.0
arc          randconfig-2001-20261204    gcc-8.5.0
arc          randconfig-2002-20261204    gcc-15.3.0
arc          randconfig-2003-20261204    gcc-9.5.0
arc          randconfig-2004-20261204    gcc-8.5.0
arc          randconfig-2005-20261204    gcc-9.5.0
arc          randconfig-2200-20261204    gcc-8.5.0  smatch
arm          randconfig-2000-20261204    gcc-13.5.0
arm          randconfig-2001-20261204    gcc-15.3.0
arm          randconfig-2002-20261204    gcc-8.5.0
arm          randconfig-2200-20261204    gcc-8.5.0  smatch
arm         randconfig-r2300-20261204    clang-20   sparse
arm64        randconfig-2000-20261204    clang-24
arm64        randconfig-2001-20261204    clang-24
arm64        randconfig-2002-20261204    clang-20
arm64        randconfig-2200-20261204    gcc-14.4.0 smatch
csky         randconfig-2000-20261204    gcc-11.5.0
csky         randconfig-2001-20261204    gcc-9.5.0
csky         randconfig-2200-20261204    gcc-16.2.0 smatch
csky        randconfig-r2302-20261204    gcc-16.2.0 sparse
csky        randconfig-r2304-20261204    gcc-12.5.0 sparse
hexagon      randconfig-2000-20261204    clang-24
hexagon      randconfig-2001-20261204    clang-24
hexagon      randconfig-2200-20261203    clang-17   smatch
i386         randconfig-2000-20261204    gcc-14
i386         randconfig-2001-20261204    gcc-14
i386         randconfig-2002-20261204    clang-22
i386         randconfig-2003-20261204    gcc-14
i386         randconfig-2004-20261204    gcc-14
i386         randconfig-2005-20261204    gcc-13
i386         randconfig-2100-20261204    clang-22   cocci
i386         randconfig-2101-20261204    gcc-14     cocci
i386         randconfig-2102-20261204    gcc-14     cocci
i386         randconfig-2103-20261204    gcc-14     cocci
i386         randconfig-2104-20261204    clang-22   cocci
i386         randconfig-2105-20261204    gcc-12     cocci
i386         randconfig-2200-20261204    gcc-14     smatch
i386         randconfig-2300-20261204    gcc-14     sparse
i386         randconfig-2301-20261204    clang-22   sparse
i386         randconfig-2302-20261204    gcc-14     sparse
i386        randconfig-r2105-20261204    clang-22   cocci
i386        randconfig-r2308-20261204    clang-22   sparse
loongarch    randconfig-2000-20261204    clang-24
loongarch    randconfig-2001-20261204    clang-24
loongarch    randconfig-2200-20261204    clang-18   smatch
loongarch   randconfig-r2110-20261204    gcc-16.2.0 cocci
m68k         randconfig-2000-20261204    gcc-8.5.0
m68k         randconfig-2001-20261204    gcc-8.5.0
m68k         randconfig-2200-20261204    gcc-16.2.0 smatch
microblaze   randconfig-2000-20261204    gcc-15.3.0
microblaze   randconfig-2001-20261204    gcc-8.5.0
microblaze   randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze  randconfig-r2111-20261204    gcc-10.5.0 cocci
mips         randconfig-2000-20261204    clang-20
mips         randconfig-2001-20261204    gcc-11.5.0
mips         randconfig-2002-20261204    gcc-13.5.0
mips         randconfig-2200-20261204    gcc-11.5.0 smatch
nios2        randconfig-2000-20261204    gcc-11.5.0
nios2        randconfig-2001-20261204    gcc-9.5.0
nios2        randconfig-2200-20261204    gcc-8.5.0  smatch
openrisc     randconfig-2000-20261204    gcc-15.3.0
openrisc     randconfig-2001-20261204    gcc-13.5.0
openrisc     randconfig-2002-20261204    gcc-16.2.0
openrisc     randconfig-2200-20261204    gcc-9.5.0  smatch
parisc       randconfig-2000-20261204    gcc-9.5.0
parisc       randconfig-2001-20261204    gcc-8.5.0
parisc       randconfig-2200-20261204    gcc-11.5.0 smatch
powerpc      randconfig-2000-20261204    gcc-14.4.0
powerpc      randconfig-2001-20261204    clang-17
powerpc      randconfig-2002-20261204    clang-18
powerpc     randconfig-r2100-20261204    clang-21   cocci
powerpc64    randconfig-2000-20261204    clang-17
powerpc64    randconfig-2001-20261204    gcc-8.5.0
powerpc64    randconfig-2002-20261204    gcc-12.5.0
powerpc64    randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64   randconfig-r2101-20261204    clang-24   cocci
riscv        randconfig-2000-20261204    clang-24
riscv        randconfig-2001-20261204    gcc-8.5.0
riscv        randconfig-2002-20261204    clang-24
riscv        randconfig-2003-20261204    gcc-8.5.0
riscv        randconfig-2004-20261204    clang-17
riscv        randconfig-2005-20261204    clang-24
riscv        randconfig-2200-20261204    gcc-8.5.0  smatch
s390         randconfig-2000-20261204    clang-24
s390         randconfig-2001-20261204    gcc-16.2.0
s390         randconfig-2002-20261204    gcc-8.5.0
s390         randconfig-2003-20261204    gcc-8.5.0
s390         randconfig-2004-20261204    gcc-10.5.0
s390         randconfig-2005-20261204    clang-24
s390         randconfig-2200-20261204    gcc-8.5.0  smatch
s390        randconfig-r2104-20261204    gcc-8.5.0  cocci
sh           randconfig-2000-20261204    gcc-11.5.0
sh           randconfig-2001-20261204    gcc-16.2.0
sh           randconfig-2002-20261204    gcc-16.2.0
sh           randconfig-2003-20261204    gcc-13.5.0
sh           randconfig-2004-20261204    gcc-11.5.0
sh           randconfig-2005-20261204    gcc-9.5.0
sh           randconfig-2200-20261204    gcc-9.5.0  smatch
sh          randconfig-r2102-20261204    gcc-15.3.0 cocci
sh          randconfig-r2106-20261204    gcc-15.3.0 cocci
sh          randconfig-r2109-20261204    gcc-9.5.0  cocci
sh          randconfig-r2301-20261204    gcc-16.2.0 sparse
sh          randconfig-r2307-20261204    gcc-16.2.0 sparse
sh          randconfig-r2309-20261204    gcc-15.3.0 sparse
sparc        randconfig-2000-20261203    gcc-12.5.0
sparc        randconfig-2001-20261203    gcc-8.5.0
sparc        randconfig-2200-20261204    gcc-16.2.0 smatch
sparc64      randconfig-2000-20261203    clang-20
sparc64      randconfig-2001-20261203    gcc-11.5.0
sparc64      randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64     randconfig-r2103-20261204    gcc-12.5.0 cocci
um           randconfig-2000-20261203    gcc-14
um           randconfig-2001-20261203    clang-24
um           randconfig-2200-20261204    clang-21   smatch
um          randconfig-r2108-20261204    gcc-14     cocci
x86_64       randconfig-2000-20261204    clang-22
x86_64       randconfig-2001-20261204    clang-22
x86_64       randconfig-2002-20261204    gcc-14
x86_64       randconfig-2003-20261204    clang-22
x86_64       randconfig-2004-20261204    gcc-14
x86_64       randconfig-2005-20261204    gcc-14
x86_64       randconfig-2100-20261204    gcc-14     cocci
x86_64       randconfig-2101-20261204    gcc-14     cocci
x86_64       randconfig-2102-20261204    clang-22   cocci
x86_64       randconfig-2103-20261204    clang-22   cocci
x86_64       randconfig-2104-20261204    clang-22   cocci
x86_64       randconfig-2105-20261204    gcc-14     cocci
x86_64       randconfig-2200-20261204    clang-22   smatch
x86_64       randconfig-2300-20261204    gcc-14     sparse
x86_64       randconfig-2301-20261204    gcc-14     sparse
x86_64       randconfig-2302-20261204    gcc-14     sparse
x86_64      randconfig-r2306-20261204    clang-22   sparse
x86_64      randconfig-r2310-20261204    clang-22   sparse
xtensa       randconfig-2000-20261204    gcc-8.5.0
xtensa       randconfig-2001-20261204    gcc-8.5.0
xtensa       randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa      randconfig-r2303-20261204    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
