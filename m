Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302429;
	b=BGo788svQlhw+OiLwKbsv7yC9jC1bps4wT8iLBsetgmMFPQPwIMGPZ2uHcrjJPf8cuAv
	 OeFxwhKIzlWg5BL+a7Qf/IRF1tp5PiB+o6SW+wWhjaRgga8s7Lkk7xFJrrpJaPujmYzqy
	 rk1EovfT/4j1x6t9Nmz0QVEnu1jZblWib6TJpY3StvIKQZChnO8SDBcZ3noc6xphS6gci
	 geazXoYHPZk2N1JiTFz+d9clw313Z4TXsOKqDhnGYCjai8Uw0uDJLOZCm2Vo9uDJJEFbY
	 dh/QPbZ6AUpORSrXwFLsk00AuXo0zoHgACt9PdstYYN5eJoDDeF68E/aDbRi1qpwsZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=FU1I/8D57MkWsoQPrT2Z2m62GOnjSdzhEWes/+cGw+3XXs4x0cfh00/WlchR+KWDUoZh
	 +KeeFqXPTdZXz6PTGx+/kzQ5cr6C2U5X/oR9d9GDrwbA+cArJLdUk/5lvSIF8Ixi1zk2G
	 YG5VQjsWoeMzej75cmSQVshETsMM6Yfgs53qWTdgrC3YZgcX4H9EEOcdEo6oGPhU94LUo
	 3Ww78AcxMPZD2EMwE+1REbP8xsdXNwosa8+aFxi4DZl5zJkzJjhmX10UrGDJVc6BhiYpK
	 rw7lwA78ZApNqlYvNvdHSdi3J0u8REcn6B051mYHCWIZFi2jzfR+/RZkUm3eR+Mww9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRMUiG7P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A31C606A32F;
	Thu,  3 Dec 2026 12:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRMUiG7P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 332B81F000C1;
	Thu,  3 Dec 2026 12:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302429;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SRMUiG7PzcRmOzRyRT5+HCaLUGlzkipnO5GXa8IR0NRAyQbuD6d1oICFD+3aluU9I
	 F+5Td6AuP+1thb1uhSoRZcRqQuQP7ltEska2JkTqn0xfrh8t3gPIExS06+QaNkqqhK
	 M14oPVP2ZKXDoFBF4mbn4dKjHx5O8Xs3+f1vib/veHy7IBhS0coUi3yWseDvWB2sF/
	 wuqx6rI/Dcs6H2rX3In5SgsyH80wfzSJtcX3BuxBxPjExeNlcKbmh/LgW/qxnUmYMl
	 wHs3vKSCxwQ1FjZGXhqVE2tIpVL1GGg47EvXOdlx7Cqw2olH9lqV0aMSb2Ok8B3XWd
	 xTEcBNhUOvAdg==
From: netdev-bot+sinfo@kernel.org
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, alibuda@linux.alibaba.com,
 dust.li@linux.alibaba.com, sidraya@linux.ibm.com, hidayath@linux.ibm.com,
 pasic@linux.ibm.com, horms@kernel.org, tonylu@linux.alibaba.com,
 guwen@linux.alibaba.com, netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
Subject: 
 Re: [PATCH net] net/smc: unmap the sg table when a DMA map coalesces entries
Date: Thu, 03 Dec 2026 12:53:47 +0000
Message-ID: <179630242773.3305.6082997498566795063@kernel.org>
In-Reply-To: <20261203125008.2061833-1-mjambigi@linux.ibm.com>
References: <20261203125008.2061833-1-mjambigi@linux.ibm.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
