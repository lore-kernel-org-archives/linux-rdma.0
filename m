Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781320;
	b=ZNDkPKp+vA7tTeie7dFeLb/I2L7fcPnGYUYJvsHLF2BO48J4FgU2DXq/eo0ciz9C1UGb
	 YjjTTnJrXCPsBnVjmr/S/eVFu+Ba3BxTXoyEFaIYKsgMUWHjtVY0QfVNcqYw304VPEb87
	 OXm71WB1Qi52IZ5orNTCG/lMmUeSfz8A5giR0Sd0bTjtxrNqXT95AbbBEgpOm90wvGpfh
	 0tthVDWVT6OmOad1FHl9rhhLn7letAkaSxbAVn0GJXt9m37avrtmGEG6OTZUSx9Qtnr3m
	 Gfh+ChSOz66Qy3cmB7SrqGyXsQgqtWcb0K4Mbyzorg3Ue9/m4pLjC9z7TnBV5MxZ1XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781320;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AxhTOFIZYZAGlevUsKCGWT6WaHrn6pDnFNfSmCcQkOU=;
	b=uzxIUgNEJn4VW67RDGMN0aXfH5pcjztBXtBenM41qu9/ee81NA6bAktNPjobBKhgIih6
	 vT5I4AbsLINHeYrSdhq9nFpJn1pL4VfMRX6UWUl0s94KedBrz3ZZ4a03kEW/vMk2G1x+C
	 6Y3a/PvQPi4uEbt7pI1B61F+S9kO0c0XqWwX8aPP9d4G7iSXphuiEYuGTC7UNvk5Ea0V3
	 1fJoAsrvtOEdlIrRKTQ0UnzcHTgTqzWni9RWmXUjin3/AOwYWJND+vtryR1iB3wts74JS
	 dbGpuFrXS7vOXMPTLGllCjBAHyCVzrEQLwGJ7i76estc9gOqx1wZkwnEuV/TEUKka6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x9RR6e5j;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7974606A31A;
	Sun, 20 Dec 2026 15:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7974606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=x9RR6e5j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797781315; bh=AxhTOFIZYZAGlevUsKCGWT6WaHrn6pDnFNfSmCcQkOU=;
	h=From:To:Cc:Subject:Date;
	b=x9RR6e5jvR8aMeq2aZr7QhH3wvz03cCjRzFIONwahdI1SWsmhraV50u9UfMpFNDRi
	 s8hW/Vk+xGuOcXvRMdW7WHB4SfeVRrrLhtLsHV06Y9mvKclo+rTGlRxrOo/c45j+Z+
	 RKD5Lz04FjXYg6Oaj7gxgwZ02mysuu0vfhKnBpDU=
Received: from P3-Tower.. ([2001:da8:215:3c02:33dc:d195:20bd:60ea])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id A72AEC50; Sun, 20 Dec 2026 23:41:50 +0800
X-QQ-mid: xmsmtpt1797781310tmyxg766c
Message-ID: <tencent_C808CA81C14084116ED97F156E0303BB4505@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uqJba87Y/8M7OGElNaQekh0NYh8ILMLL2+WAw8c5l8irRIorB8S
	 mgHT80f3/CF4QR26CsklXy+gXuDLjXOeVzsy6s0KqCDwvru5Hs6jz0wUp2xctdfd4XypFWjXKDqD
	 CDfYgZCu7/gT25akuJ7XjA0z3wWGeanyeLBAO4Tbb2lngc3NgdzRkOyYNdRn6AZapedimuO+ohwH
	 +HC+tSsqViz56NtaHrOPbSvix/57nFd37n5t7uK0c1HU0LB1WmBgwLnlJja9X9v8wmKwyPljfg+I
	 7XBEooHnMag9ec8Gc15Je9g8MLKboJ3urA24AJCmIwylSHJIjWaJGrTlc5iNCVPiS+dmcGdcI0Hf
	 JIpCk8g1U2DdLSbyohQg4hPh3hUixYpabYsKUgZUU2uENc7XcXQ8+FQEOKLSY6IkQ2Ax73X/poPA
	 BocsDDBwTsZ5SkGK503MY2hnaooSajs1u8AbuTnCz9ze4MnUZvnv7TQhu0xc99FJtzaU98AbB25h
	 KoNhjefYhtx+NhXGUg+95LSRQuGIoooVkdRZuy3d37cVi0jXwxNNlVauJZivbeeUahZQfikjS1S3
	 7osF3N2rOGMYjlHDMXzFNFys3JcSqVgmPz+HOYuaBsVHKPvFdEmck4qL6mZCFSt1HURl/wxIi9xC
	 Vy1ldiICPFB+axn43M5w8KROf9KOpo6qRgfZM9y8IPP5Yr/7Yg2nhwgCqG7f9Y+oFGqv6lFB8d8b
	 hG1AK5HEFqjPSgdSGf9hNQFt7VzgHPAzULqEtmfeke/STm6NuwcyMweV5/pJ613g+C7eaf2rDMrB
	 hz1QdbkuAxZIZbOOv41sdVOXDOxqnqoSF5SFaWn6WZzMX2sOIro7vdxnv+bIot7zHbTx7r7ZaLq7
	 Mva1NuSil8PsmGEbn9WMyEzB4H3GY8FWsGWCEba0jUU/Xen7P2IpGrlSeQjeUs5PatXR45d5AoZ/
	 UYn9+R0bVsOfuQsGUbeRq+3yx58iCvsd1SnoWXQ5I14ws98+4iFrBowfd2dPj0JlC53yg0ExSdG7
	 HrId78Vje7L5xxDgn/9hVVYygaiLUoWjz0i2TgEG8awcNUq5iB
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Ziyang Yang <1762197443@qq.com>
To: netdev@vger.kernel.org
Cc: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	linux-rdma@vger.kernel.org,
	Ziyang Yang <1762197443@qq.com>
Subject: [PATCH net] net/mlx5e: TC, Fix sample restore modify_hdr sharing across flows
Date: Sun, 20 Dec 2026 23:41:48 +0800
X-OQ-MSGID: <20261220154148.335047-1-1762197443@qq.com>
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
Content-Transfer-Encoding: 8bit

mlx5e_tc_sample_offload() derives the sample restore object's obj_id from
the restore_obj (sample group/rate/trunc_size/tunnel_id) via mapping_add()
and looks it up in tc_psample->restore_hashtbl keyed only by obj_id.
Flows with identical sample parameters therefore share the restore object
and its modify_hdr.

However, the restore modify_hdr also contains per-flow data:

 - the FTEID_TO_REG post_act handle id, set by
   mlx5e_tc_act_set_next_post_act() for the multi-table (reg_c_preserve)
   sample path;
 - any header rewrite actions parsed before the sample action.

When a second flow is offloaded while the first one still exists, e.g.
tc filter replace (cls_flower calls fl_hw_replace_filter() for the new
filter before fl_hw_destroy_filter() for the old one) or a
make-before-break update, sample_restore_get() finds the existing restore
object by obj_id and returns it without looking at the new flow's
mod_hdr_acts.  The new flow's pre-rule keeps writing the first flow's
post_act handle id, while the newly added post_act rule matches the new
handle id.

Once the old flow is deleted, its post_act rule is unoffloaded, and every
packet of the remaining flow misses the post_act table and is silently
dropped.  tc still reports the rule as in_hw and psample events continue
(the shared sampler object is still alive), which makes the forwarding
blackhole silent to control-plane checks.

Keep the restore rule shared per obj_id, but build the modify_hdr per
flow so each flow's pre-rule carries its own FTEID_TO_REG and pre-sample
actions.

Fixes: a81283263bb0 ("net/mlx5e: Use multi table support for CT and sample actions")
Signed-off-by: Ziyang Yang <1762197443@qq.com>
---
 .../mellanox/mlx5/core/en/tc/sample.c         | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
index 93c62d3..b6d186d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/sample.c
@@ -43,6 +43,7 @@ struct mlx5e_sampler {
 struct mlx5e_sample_flow {
 	struct mlx5e_sampler *sampler;
 	struct mlx5e_sample_restore *restore;
+	struct mlx5_modify_hdr *modify_hdr;
 	struct mlx5_flow_attr *pre_attr;
 	struct mlx5_flow_handle *pre_rule;
 	struct mlx5_flow_attr *post_attr;
@@ -51,7 +52,6 @@ struct mlx5e_sample_flow {
 
 struct mlx5e_sample_restore {
 	struct hlist_node hlist;
-	struct mlx5_modify_hdr *modify_hdr;
 	struct mlx5_flow_handle *rule;
 	u32 obj_id;
 	int count;
@@ -259,13 +259,10 @@ err_set_regc0:
 }
 
 static struct mlx5e_sample_restore *
-sample_restore_get(struct mlx5e_tc_psample *tc_psample, u32 obj_id,
-		   struct mlx5e_tc_mod_hdr_acts *mod_acts)
+sample_restore_get(struct mlx5e_tc_psample *tc_psample, u32 obj_id)
 {
 	struct mlx5_eswitch *esw = tc_psample->esw;
-	struct mlx5_core_dev *mdev = esw->dev;
 	struct mlx5e_sample_restore *restore;
-	struct mlx5_modify_hdr *modify_hdr;
 	int err;
 
 	mutex_lock(&tc_psample->restore_lock);
@@ -280,13 +277,6 @@ sample_restore_get(struct mlx5e_tc_psample *tc_psample, u32 obj_id,
 	}
 	restore->obj_id = obj_id;
 
-	modify_hdr = sample_modify_hdr_get(mdev, obj_id, mod_acts);
-	if (IS_ERR(modify_hdr)) {
-		err = PTR_ERR(modify_hdr);
-		goto err_modify_hdr;
-	}
-	restore->modify_hdr = modify_hdr;
-
 	restore->rule = esw_add_restore_rule(esw, obj_id);
 	if (IS_ERR(restore->rule)) {
 		err = PTR_ERR(restore->rule);
@@ -300,8 +290,6 @@ add_ref:
 	return restore;
 
 err_restore:
-	mlx5_modify_header_dealloc(mdev, restore->modify_hdr);
-err_modify_hdr:
 	kfree(restore);
 err_alloc:
 	mutex_unlock(&tc_psample->restore_lock);
@@ -321,7 +309,6 @@ sample_restore_put(struct mlx5e_tc_psample *tc_psample, struct mlx5e_sample_rest
 
 	if (last) {
 		mlx5_del_flow_rules(restore->rule);
-		mlx5_modify_header_dealloc(tc_psample->esw->dev, restore->modify_hdr);
 		kfree(restore);
 	}
 }
@@ -532,12 +519,22 @@ mlx5e_tc_sample_offload(struct mlx5e_tc_psample *tc_psample,
 
 	/* Create sample restore context. */
 	mod_acts = &attr->parse_attr->mod_hdr_acts;
-	sample_flow->restore = sample_restore_get(tc_psample, obj_id, mod_acts);
+	sample_flow->restore = sample_restore_get(tc_psample, obj_id);
 	if (IS_ERR(sample_flow->restore)) {
 		err = PTR_ERR(sample_flow->restore);
 		goto err_sample_restore;
 	}
 
+	/* The modify header contains per-flow data (e.g. FTEID_TO_REG post
+	 * action id and actions applied before the sample action), so it must
+	 * not be shared between flows that reuse the same restore obj_id.
+	 */
+	sample_flow->modify_hdr = sample_modify_hdr_get(esw->dev, obj_id, mod_acts);
+	if (IS_ERR(sample_flow->modify_hdr)) {
+		err = PTR_ERR(sample_flow->modify_hdr);
+		goto err_sample_modify_hdr;
+	}
+
 	/* Perform the original matches on the original table. Offload the
 	 * sample action. The destination is the sampler object.
 	 */
@@ -552,7 +549,7 @@ mlx5e_tc_sample_offload(struct mlx5e_tc_psample *tc_psample,
 	 */
 	if (attr->action & MLX5_FLOW_CONTEXT_ACTION_DECAP)
 		pre_attr->action |= MLX5_FLOW_CONTEXT_ACTION_DECAP;
-	pre_attr->modify_hdr = sample_flow->restore->modify_hdr;
+	pre_attr->modify_hdr = sample_flow->modify_hdr;
 	pre_attr->flags = MLX5_ATTR_FLAG_SAMPLE;
 	pre_attr->inner_match_level = attr->inner_match_level;
 	pre_attr->outer_match_level = attr->outer_match_level;
@@ -575,6 +572,8 @@ mlx5e_tc_sample_offload(struct mlx5e_tc_psample *tc_psample,
 err_pre_offload_rule:
 	kfree(pre_attr);
 err_alloc_pre_flow_attr:
+	mlx5_modify_header_dealloc(esw->dev, sample_flow->modify_hdr);
+err_sample_modify_hdr:
 	sample_restore_put(tc_psample, sample_flow->restore);
 err_sample_restore:
 	mapping_remove(esw->offloads.reg_c0_obj_pool, obj_id);
@@ -607,6 +606,7 @@ mlx5e_tc_sample_unoffload(struct mlx5e_tc_psample *tc_psample,
 	mlx5_eswitch_del_offloaded_rule(esw, sample_flow->pre_rule, sample_flow->pre_attr);
 
 	sample_restore_put(tc_psample, sample_flow->restore);
+	mlx5_modify_header_dealloc(esw->dev, sample_flow->modify_hdr);
 	mapping_remove(esw->offloads.reg_c0_obj_pool, attr->sample_attr.restore_obj_id);
 	sampler_put(tc_psample, sample_flow->sampler);
 	if (sample_flow->post_rule)
-- 
2.43.0

