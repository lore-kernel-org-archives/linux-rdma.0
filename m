Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784373;
	b=kadRL6bbJioWlYaqw9/RRMI90EhuTlw5GgdFKaJWCUBYRxJfH+2QW9VdQfopZu+lrWBG
	 ZUw3p2eW5fosEUHlh8DXZeB2LIqyQmDxGx8BNIasDHjJ7wYg5Rlldo/cpUqTlqI4cuGCD
	 F59CwatRVZwHS9LnegoofnciCok43piTHESU5DpS+DMyGK8ifmS3AxWdnbMe3fpriZIqP
	 vf300R4QhZhFDIxgrlw6RPidyURd+G5xLo/bmAvq0jKgGKj6LhMV3kpIJWQCdjkQjJ3qN
	 J26Z4iWbA2GZNjAFI5Wrb3UIxOe2kK/A6cB+xFfd/bINVOJwqI6QfksZjuoeh9+otEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=VCGGjWkperPA/urKYJBXUVd1uFHncxEk8b8txIy9uNB/iJPqzLYP1cAZ7GvgNudq/eVk
	 j5+DjUZyYG7JbrtIvSwL8daA+pz3U4vd7gWJ7NYcd3/F2fW5TgX5s3xQ0MTDlZhMbXPU3
	 WAsUIAXFCMleGs92B5i83ykVychsk5084HuKKDdhrT6ZvuZ0l0VveSBnA86+KTkdugE4w
	 c71NQv4S2D95hOKpW9Hgp7+8AN1lusKkCBLJ76UFbnxk16nDTmV2Bw2kA7zxWl6phyKis
	 6yUgB8SSkjddeNADU1ft3CZfmPjaV+lFf2oywfEO7TnbkMLuUhSwzsgFgdRdrr7gVHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVbuTrbM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054A5606A31F;
	Fri,  1 Jan 2027 06:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVbuTrbM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABD861F000CA;
	Fri,  1 Jan 2027 06:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798784372;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aVbuTrbMIw2vzIvF9jG0c0++7n8XVO0hlcKRCcg8KElPt/2KLKDNfCRJxlM8F3AL/
	 TIJI1yHN00E1wDUnBN9I7Y5iR5Ce4S75WHor4wMXocsXE89FX27FVTApuVy42R+OVz
	 qzLNxoBBTZwt+HI1qsqN5/07kmpjVg8+72aKQ+2VrrHjaeYZuhSeHOYoFxH2ySZCZZ
	 /OnY0A4TFSKMtnMwlMKjINIorH/NNqSTA3/CKZu+SW9eDCVXQj6En1hSKHxJPYrTog
	 V4mFyqdtqr1i7RYJY56D6qrWT/yGG7t4MkPlt7oMfR8zNUvxOB2VIgV178oY4H8eMR
	 yu8yItqJ6JpiA==
From: netdev-bot+sinfo@kernel.org
To: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Mahanta Jambigi <mjambigi@linux.ibm.com>,
 Willem de Bruijn <willemb@google.com>, "D. Wythe" <alibuda@linux.alibaba.com>,
 Jakub Kicinski <kuba@kernel.org>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Paolo Abeni <pabeni@redhat.com>, Dust Li <dust.li@linux.alibaba.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Tony Lu <tonylu@linux.alibaba.com>, Simon Horman <horms@kernel.org>,
 linux-rdma@vger.kernel.org, Wen Gu <guwen@linux.alibaba.com>,
 Hidayath Khan <hidayath@linux.ibm.com>, Wenjia Zhang <wenjia@linux.ibm.com>,
 linux-s390@vger.kernel.org
Subject: Re: [PATCH net] net/smc: recheck a connection after the failover's
 wait for a send slot
Date: Fri, 01 Jan 2027 06:19:31 +0000
Message-ID: <179878437124.3287.8323613973012141816@kernel.org>
In-Reply-To: <20270101-b4-disp-c8aa3180-v1-1-1888b6accfc1@proton.me>
References: <20270101-b4-disp-c8aa3180-v1-1-1888b6accfc1@proton.me>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
