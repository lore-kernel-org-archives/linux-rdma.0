Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031207;
	b=KjpmeHnDi5Cn64OlZncGZn933wEVDXq+HAJsQZyfYX/4Z3f2e0QUF9jLbfIJfUTRSBek
	 pcqjA3QalQ23ztPWdVFHHagH5EWzlr+jLeHet/gX5ny8VKyBjiQBiHBlOpcRSvf3x8OhM
	 jaWAP4y79/8PBNM7yXUB+f4y6VTSZ6cTiBPcN7kCjYx1JtioY7+gQJROztSXVqoMIcxUd
	 UDnkK8i1J2zdQRN9uQW4pX+cM8EBKoscWqn9zBHrtK7Y95hSgkhLFJkp1V/dGNEP2IddV
	 aDk3/MwgkxZiiItyJMCcLTQGNoRi+9uOnsD3meXdwGkUrQFHmzzYw7KYkyxzJS5BAlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031207;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=vE2zvNnDG7v1ixWhjwpSbw98FNUDaxpPnGkcdm2C1Lo=;
	b=G1BpNIs3GfOTt94qKFs8RugkKEFd3gywW8oBICZo1RJE69D28JTJC6zlWWsYFsyu6E8a
	 HRHDGMZcqautYZe/sMX1jLJyV7MKXZp+idLAF5WetkMJUfCrsaKSoGtPi8GDUFU9RSE8b
	 40tvnCHLcWwCvs2JBDeTyiGGu+vxxbHYHaiOWljpznteUXbaQoN/nK9RMQ6qOlpYCKmf5
	 XYe+EnEd9T62xIcSMi/18wpAz7m0NLpkTt3z6X9Pgw9UyjsSD8Wc8YOIIS6esw4xIwKRP
	 vePA8h5BfOGfs3yBP7loNcw+vjPAWcAaKLn8Q2AHvJ99U72xHf9+nlmCuZjVXellQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=T883eugk;
	arc=none smtp.remote-ip=209.85.222.225
Received: from mail-qk1-f225.google.com (mail-qk1-f225.google.com [209.85.222.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C35606A68C
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C35606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=T883eugk
Received: by mail-qk1-f225.google.com with SMTP id af79cd13be357-94961d90b79so1035082085a.3
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031204; x=1796636004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vE2zvNnDG7v1ixWhjwpSbw98FNUDaxpPnGkcdm2C1Lo=;
        b=bl5X3mVtQJaSlQTANcUKa+J5szvSlINIyahsT3GqGvldTElFNxiawgpJcs3qnNt4Wq
         sN3IZzJNbVui6f9I9Dw4tfo4b793k9TQyt/YlqohLDJ1kx058om0P4pJ+PJMqwE02mP5
         6M/vkxMBEFBUT6075ZIP6As3hbOXC1p43weRATlIT2/6JBcKTMX/vwRP/coWNFANl+1X
         Ainmv8LUockBLilKwWFqnXLVDtA/7vOQh/popIi66l9KFlJfDQSAv7G8q3jL4HCJPhsh
         dcLMvWiPGsBzM4vRVaxdIt8vq/Dj1ib4GgXLNPWWnt+GuAy/DmXkoKqfNiavFoUa9Ej0
         qQXA==
X-Gm-Message-State: APuU4Z8Vj055c2JUYP3jMt/tzXKwbfzZSy9lOAoD6X4nbhIhveuXKyVJ
	4+R03VbcjV04qULwfKG+7uxGJPelYbVAATo5iHe8dimYJRK0xpfJnkozLjHWQqpkBN5d6ZmREPY
	Wjoa9Rh5FvO8k01v9kb9JKWviljLf7eMX05uu5eq7ZSwrHFaVCceTjfU80tRxtJc/oqN1/0mPNK
	SE85BLsIRwe4aMyl+TGfAmoIDCvBkvCUuXimikGMUECUx4TwkcDS4HmHAK6XEF1+0OqF48b7KBC
	b2jV3u2xJAuDqqkSfm7
X-Gm-Gg: AZFdTZd4uM6/oR3Dd9JOlO42JJhSu8FJ2UNjRuNN2pQNnAzHtufzdIa1R3d0a0gm1hz
	ZwVkUvLLqKCgOU6nVOT041ypjiA4R31L2revRazvBGYQbQjBs9ULTx4ZFW5c0cI/Egzj+dO8oKP
	6KxZqdJHzowLw19vb4mw47VadWwgbYsuaRmw38GbUYuUd8g/Jh2FfAbwirblaof/qkVLCyNSaIp
	d4w1TWf2gk8lC4smXpNER/JD6tHVoMIypUmbkqyq/eeeGi1FRqdcV2ZOigHPGXvMHIWExBNOKkL
	422SG9fqmFAp+bb9OnKF1K1JEtdQTT3tWX1HzPcTLhypLM1aUjTJabvQcogK4jvMZN8ZVZ6z/cS
	dKAv3bs+3eGBSCIeMto2VHcD3cpHS7hP1mtQxapZKqSR8OzDO3KxQY1snNQNucazMBxEgIVXfpH
	wFJ0BLEEqmnNqkJHotvw3MeSAmUGmR4d2gOWbOyzk=
X-Received: by 2002:a05:620a:199b:b0:947:1d0a:c8b2 with SMTP id af79cd13be357-949ba9a9672mr5944511385a.45.1796031204522;
        Mon, 30 Nov 2026 01:33:24 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb22480asm268583185a.5.2026.11.30.01.33.24
        for <linux-rdma@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:33:24 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b592e9841bso7381653c88.1
        for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 01:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796031203; x=1796636003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vE2zvNnDG7v1ixWhjwpSbw98FNUDaxpPnGkcdm2C1Lo=;
        b=T883eugkCLh/PddyEeGvfKUpX5iz3ENkayfibRhEwOkJMm6XgudBrgSvk3oBUrMrwt
         vTG/iUG8/WezPEk4ctGmiPtqS3gBJaw5wBTU4fSXRS2AwEKUI/oKEcGhVNOB9UgVHK+6
         8mQ4CP1jmuGszvtCVDMoy0rtFc+SH19tBw4R4=
X-Received: by 2002:a05:701a:844a:20b0:1b5:ade5:da90 with SMTP id a92af1059eb24-1b5ade5db51mr3581713c88.1.1796031203239;
        Mon, 30 Nov 2026 01:33:23 -0800 (PST)
X-Received: by 2002:a05:701a:844a:20b0:1b5:ade5:da90 with SMTP id a92af1059eb24-1b5ade5db51mr3581686c88.1.1796031202469;
        Mon, 30 Nov 2026 01:33:22 -0800 (PST)
Received: from dhcp-10-123-156-114.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm124488288c88.9.2026.11.30.01.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:22 -0800 (PST)
From: Selvin Xavier <selvin.xavier@broadcom.com>
To: leon@kernel.org,
	jgg@ziepe.ca
Cc: linux-rdma@vger.kernel.org,
	andrew.gospodarek@broadcom.com,
	kalesh-anakkur.purayil@broadcom.com,
	Selvin Xavier <selvin.xavier@broadcom.com>
Subject: [PATCH for-next v2 0/4] RDMA/bnxt_re: CQ and QP updates for app allocated queues
Date: Mon, 30 Nov 2026 06:53:40 -0800
Message-Id: <20261130145344.322857-1-selvin.xavier@broadcom.com>
X-Mailer: git-send-email 2.39.3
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series has two CQ updates (CQ overflow detection on P7, CQ
coalescing for depth-1 CQs), a cleanup of the PSN size and QP HWQ setup
paths, and support for requesting STATIC WQE mode per QP from user space.

Please review and apply

Thanks,
Selvin Xavier

v1 -> v2:
 - Patches 1-3: no changes.
 - Patch 4: tighten validation of the STATIC WQE request (device SGE
   limit, sq_slots alignment), keep the HW reserved WQEs on legacy
   chips, and drop the power-of-two requirement on SQ/RQ depth.

Abhishek Mohapatra (4):
  RDMA/bnxt_re: Disable CQ overflow detection on P7 adapters based on FW
    support
  RDMA/bnxt_re: Set CQ coalescing max buffers to 1 for CQs with depth 1
  RDMA/bnxt_re: Simplify PSN size and QP HWQ setup paths
  RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP

 drivers/infiniband/hw/bnxt_re/ib_verbs.c  | 206 ++++++++++++++--------
 drivers/infiniband/hw/bnxt_re/qplib_fp.c  |  14 +-
 drivers/infiniband/hw/bnxt_re/qplib_res.h |   5 +
 drivers/infiniband/hw/bnxt_re/roce_hsi.h  |   1 +
 include/uapi/rdma/bnxt_re-abi.h           |   9 +
 5 files changed, 162 insertions(+), 73 deletions(-)

-- 
2.39.3

