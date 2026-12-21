Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829826;
	b=UUtSnjbJRi0n13L4GHmmQLqzznvvNTDKcOCzCMlNJLeOa4X+fbqmHCEVJESChH3NsB74
	 3R4KtuB58RjkRc1RQBar8zNmNWlhBl9uM7s3l6KZ/pxa9q5DpKsUd8a4La4gnwQ1ZIV6l
	 y17qT4MpxA8KWUMQcUbqiEb8KaSwwx6IrFjY7i2GIddjM6UbOjbA+SJANjMeLZ6h+yQmU
	 jAyawuSUhMhf9GTx1FqTfUFAe/rrtuD2fn8orgWs+YPtKRRcxKTpDI/ZlfXk1d+L/BiA8
	 WHc2PrHO1jnwtYVdmiZqz+uVSY+E9SSFvQJUG/eLzKNKN/TTp076BH+u+TVNg/rKP1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=ABIUOvQbUuwOpVJlAebexiyMezLMG9VxpYfm1Tz7jcBnd4aCo5MLoe2bmRjSKF0hB4w7
	 F3ZOVvM2BQfciU2kaObx0d6CucpnunT2XlkO3iYm4enXB/r5PlzbvlZILii6uKu6dz9je
	 wOBrJF5sTMfnxlLq4z+l7QP+p3/t9UAtaW2B4Co4z9iEBRd4/caXi2NHnw/ADPZB5FkzU
	 SNu5CyDDT8KIhnixFjRy0WUZ9vFFcnR94oKOlnDZEsTaQQi2Pys0P33FSdxDFw9RwEWoi
	 BP6M2riwnIIOswr8Bg0sAAfaxym0mKZSMwxNCVa8gLXZdOjAVEBPv06qJaXRv5/Z20g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8xn2i4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E60B606A33A;
	Mon, 21 Dec 2026 05:10:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m8xn2i4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0330E1F000DA;
	Mon, 21 Dec 2026 05:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829826;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m8xn2i4MSO+4z+BHZ5FQ77rjOEMLLl+23XjebJ47m75VqwZN8qpvjQGza0+uISL6C
	 ELBlBueGdqksOcz+K7olb5sdzjBvHfiAObrOFlqW1ZGxwZrEb8dIgBMjRDwvnMwSMh
	 6AhyJXkIS5Ua96U8CjJW1hewYrWGjWVxmbR4InBykHLoQpeb+luoyBn0Z+IL2rkKWo
	 gJWxVq0pttcixiUl34+jSJLrynWrGL4wbkxWuCjry56RxcuvAsybSSuzsrjFZrEaIi
	 zIZ5sfA3Wrnplk9eDskWAJarpOcvbRtT7g/CQ0WCyidXm0AoOQZsRP03VYLKcse709
	 gRNZ+W3+t/DJw==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Allison Henderson <achender@kernel.org>, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, netdev@vger.kernel.org
Subject: Re: [PATCH] RDS: IB: add smp_mb__after_atomic() before
 waitqueue_active() in rds_ib_ring_free()
Date: Mon, 21 Dec 2026 05:10:25 +0000
Message-ID: <179782982558.382735.918437119278063312@kernel.org>
In-Reply-To: <179782946960.3834726.10799948048744227623@otcaix.iscas.ac.cn>
References: <179782946960.3834726.10799948048744227623@otcaix.iscas.ac.cn>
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
