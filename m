Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437160;
	b=X8qf1tztkoijH6Eni935SDi9KMjc3ohwebjDNc9OogZ1w+VciZ1OYvkvqPbKc4KQCF1o
	 GRZVHWRAIWgKaLQULNRAGOGb0X0LBm3tSH6b/8Dju+jACgjry1FvlW1NNWS/f7GBgtQFD
	 RgYBhRH/jYEkHxoeP28WYx9cAnyAGtc7jvKNl8ydSCzjBcJ5p9j5NTJALvAlfgoOnqy07
	 k4Xov3T4rsVKt78Qq0Nckl/PGthXrI1cVAsj+7ATHd6HCFmVMvpHIUHxa95hSCfd/ZiwW
	 gxhaWLtKeN4B0KSU4GvfPHbdWx9PwqdnjHGbknU6yQmwa5c1vaBg0p3tz8o0FZ/dQDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
	b=BvjgTDpBm/tZRohGtG4/gt4G4AxOgpqNlT300F1+9NggmXudYqEkKqCBKoyOZtiNBaIK
	 pD32IpTmK2U1hwWhSoBvKCFsfU0DBu4jEgV0tpbJcJe2ttZOdZDMQMN3UeGETKrr8RPPH
	 QFGRVyXHaPflbSkAVLhKUJT76N+JQthByU1Jbe/IP8TuRzeWAPwkFCImv6aaeJQ7eJ2IC
	 bLSayX2w+QPK5MXWwFZPPZLF2ua3OjDxncow4RKfvJ08Bir/qMVfppjQ+z5kHRZEgtJYu
	 /xX+v3QqGua89zotLP47cOwyUgMHIQ0LumH2lpjnW2cU4JeBhj4TDwWz1SYfxSteajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AE2AfxBw;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C11606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 16:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C11606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AE2AfxBw
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2066529c88.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 08:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437160; x=1798041960; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=AE2AfxBwLuJmB3TgGWLjCTZdfmEeEFnh8CDU+r3y5qPfz4O5e/DSn5YNoj3pqeQGJT
         6MOPvOtUAKSzbDduB8ifolu1zHhpKB5IjaxJGguWPZZO/scPzOUMpzCDLTzF6hHLt1pY
         LPNtjff1UpvB+Xr4rJKntqkGF/3EIRe7iy0NlSYF01ZhQE2QFs6P6mZ+qbsWCbjBYNBV
         sgyG0QM6F4OyzaiHngfOdY3V5Wmpb22bvEU9UlCEU0PW59Htqb3F7nUVpkrJIzPT3QoC
         6KMuOkdBPmbcpVgSrgnY6SFcZMgX9ml9t6/BCZlmUFv3TozRlCbRIXuDIrYz+HY8hXZV
         72XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437160; x=1798041960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dj8kcccyAyrC3jmQPBRVH/b6MxyG6yvdt2SAzVRN/8A=;
        b=YNzVIiHenpLSHSJxiP42dlBikpMNtGaiad34R2tSjtAheAaAD/2fcX/2YjB0sn5xu7
         TInCju68SVtiyCUO20pkP2wREQjnZ3axxsZF1nZzZ8Dy+bXC5j2EEefv++dKuHjFh6d1
         G8zooNK1INiEWb5Cc7NpfwJIp9Th8ysPMzBPcCjETHJRz/yr4a3B1sYj9e/v0z+Qrx5T
         BoG0jNy0I5hhLG5smtVAAG8NGFfuBoX3znTxBP6QmHaPpG4oGIsBsVLhrqh3xZAR2HH9
         pL5Fm7yUf2XTf/pI8bQDlqwYw78mgELvD/yH/rXz6Ig4RwiyXjrkFVe+J4QXMOAa2zHS
         g+Qw==
X-Forwarded-Encrypted: i=1; AL+hErHTcre6MOqAbFMizUvGiOvEhtd/84kSdwG4m9KlKPU9fZzGg764nq4mNSpK1T2OxNVUN6U/h7RJjx7InQCRgg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFLIbRddekaN4+q45HfDoIgHafWWJKRigzNs+63DfM2lJ3WVJVd
	7uPjJSaLO1015VCZLrnT+vUHcvudbMLCzi9rcFzs0HSL16xB7hFVY/F4
X-Gm-Gg: AZFdTZdUGFXOjGJlfhLhs+9NqGMFgxr4o4WekPyS1GBtDScALaP7pytM5zE6vkEEnq6
	Q+ENok+0EWeMazSv48+J1N7rtySbJh1sOSZ6vfezdQ2p2FdqSNO7UPaGQc+R1aLmLgMUZbH2c/9
	gjYWU0VeyuEamm1qbgGXHnzPit5JXizsAP9AkhhEUOaA5oqQDpLN26SenJ02X14NiGWr/RuiIVW
	LC7v3T5nbLJvKWcg1ouwCyzYzv0TNa5+wxCAH32qP9J/oxoxYP+byFmsch6tAfDiC7v0t4ED7Qb
	Oez8lfANSVL86E/ooXLojhY7jrs4RhmJ7QbozX690sOZlY8FsGlDvP4oWpDwOuqAVUl/rZl8xcy
	x3PmyNWv0DKayUxoCCNBGoGRcRHl030VzvMxhOSYXm5Y6JLQJuDJdBN5Yg/db6Dfoy+6TEA9r62
	GoGSgXW9KduJRtd+sb3FsZiyiAG4aTQqcGfYsHX+wUoFL/AHDzMPdjL6PGu53x/ub64bL6JBwDp
	qVYSfRwwxVnUbMsSU/hVbSTFXhxN9/gTfYwIDR6G+PRgKqPJrfiqUN0Vy4i0g58rVEBmRXtQl2P
	rRpnvQpaBkh5CopnC3DsE5e1FtoCxFvzI5Ap1Cm0zDxOMOPGXUfryHb3OSdZDvR19i9TqHOfMde
	ULTNk6LOhXbY+6wwL0koiJOx1sNCQfxqvxss=
X-Received: by 2002:a05:7022:b14b:20b0:1b6:2c3a:ad13 with SMTP id a92af1059eb24-1b858f4cedfmr3142152c88.12.1797437159590;
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:59 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 13:05:33 -0300
Message-ID: <20261216160533.26497-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160533.26497-1-paulnejaoff@gmail.com>
References: <20261216160533.26497-1-paulnejaoff@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

target_submit_prep() takes the protection scatterlist from the fabric
without checking it. sbc_dif_generate() and sbc_dif_verify() walk it in
tuples of 8 bytes and assume each entry holds whole tuples, and iblock
expects one tuple per protected block and silently builds a short
integrity payload otherwise. A fabric that forwards untrusted PI
buffers, like vhost-scsi, can make the target core touch memory past the
end of a scatterlist entry.

Once the CDB is parsed and cmd->prot_length is known, reject protection
scatterlists that split a tuple across entries or are shorter than
cmd->prot_length.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: def2b339b422 ("target: Add protection SGLs to target_submit_cmd_map_sgls")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
v2: No changes.

 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343b..42c9a79c2f 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -1772,6 +1772,35 @@ int target_init_cmd(struct se_cmd *se_cmd, struct se_session *se_sess,
 }
 EXPORT_SYMBOL_GPL(target_init_cmd);
 
+/*
+ * sbc_dif_*() and the backends handle PI one tuple at a time. Check that a
+ * protection scatterlist from the fabric holds whole tuples and covers
+ * every protected block.
+ */
+static sense_reason_t
+target_check_prot_sgl(struct se_cmd *cmd, struct scatterlist *sgl,
+		      u32 sgl_count)
+{
+	u32 tuple_size = cmd->se_dev->prot_length;
+	struct scatterlist *sg;
+	u64 len = 0;
+	unsigned int i;
+
+	if (cmd->prot_type == TARGET_DIF_TYPE0_PROT || !tuple_size)
+		return 0;
+
+	for_each_sg(sgl, sg, sgl_count, i) {
+		if (sg->length % tuple_size)
+			return TCM_INVALID_CDB_FIELD;
+		len += sg->length;
+	}
+
+	if (len < cmd->prot_length)
+		return TCM_INVALID_CDB_FIELD;
+
+	return 0;
+}
+
 /**
  * target_submit_prep - prepare cmd for submission
  * @se_cmd: command descriptor to prep
@@ -1819,6 +1848,10 @@ int target_submit_prep(struct se_cmd *se_cmd, unsigned char *cdb,
 	 * if present.
 	 */
 	if (sgl_prot_count) {
+		rc = target_check_prot_sgl(se_cmd, sgl_prot, sgl_prot_count);
+		if (rc)
+			goto generic_fail;
+
 		se_cmd->t_prot_sg = sgl_prot;
 		se_cmd->t_prot_nents = sgl_prot_count;
 		se_cmd->se_cmd_flags |= SCF_PASSTHROUGH_PROT_SG_TO_MEM_NOALLOC;
