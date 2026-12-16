Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401492;
	b=yJXWQV320pCSJxJrk9SxxC5Ba3+TrECV4xm4Q/UeINZ7AHrOAV2lzWgXByDutYBOrjjH
	 n4DOriFDLUHFJ6BqywDc4tw9/P5aaQzwzVQhW6RSNssrGMhOhVu/Zuc5YOjG6NnYgCny4
	 RwHcFTIRV5NLhwY3gZKO/Nq/Qkf09NhCIdSEjyK2ES2kx/VaUshUm4otCQB4Cxsfc+nlS
	 7574Xovc/6YIj93NSTqvKQk47tY0UWKXEgJGWxoanVp2gmUkw3NZqbVujOOmN9BZt4lL/
	 pZj3s8VU6DcfoVlR9ew8QPxMhJuHW44FHaL4QQ7p3WlCtlxGrI1ZoYq1/2818Dtilgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
	b=w0GBpmvfK3olAdOvsWA4JshBFQ70TJy1+E3gLsi98hjE5GPY6BCI3lVIr0LZBUG1BHN2
	 zkN1TnSzOlLsk+laVw/M3Qt2oZzqtUHBZsvfOBOlppI9o2vyw/imMC2ndq2OkL/5+mq1Z
	 DNPuczQRTBFlVUeqEFdnAgTfbUQEioQJeIS+8bPXg24pMpWFL4PvhqxOIXvfd3afa2egV
	 SA2yw5T6LpTP3uiACVaXuHGjDTm4fgGdZCiV0KxHkt+FgDW3HXplyQZ7N+pUf677uFJF5
	 INQhVTc2EWzqCbOEpAqeS03NYITySKJCJvJmJRPB2M1F+PKsG/30t5faIGzuD6VpIGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1mpz6x8;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAF2606A33E
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 06:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAF2606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N1mpz6x8
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so2088526c88.0
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 22:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401492; x=1798006292; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=N1mpz6x8t6JE8Ix+beu8m+4RLo9uv3m3aWunulpirgPXMSFos4jYK52XhnRfr7r+Sg
         cDYt++CrhS6a+ABNN9rnk/Pam0kQ09THgM8KH/gubtOYbIaF6vVa3kAmcIFTxCMLFXJ4
         4+o8/H37xB4T8ApCNWORM2t5CWkeqP/6LmFKW4cP1/xYWO/yE434pk7oI+7iSrNKpGHZ
         3XYYxdvzw0C8cu4ao9Mv4TYyEgOTd3T9MidkkQahOdMcN6vdiE6j+8qZsxn/UXjnXQ2S
         OTKweblkG3qD8uL+Y4bMlkltV8IK+3gKY7ThSkcX5r2lsD6Xy4GtR+gfSd67VX3j45f3
         PbiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401492; x=1798006292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vixI6UXnYlLQIloIdzV+HZy/jlMLlyv5a2ybSUtRjWE=;
        b=fbC0Nds1gRY9+cZQpTnNBOriKpZibJwrppjEHdM0qlfft5i2TKNZLXo7/e5IhYinxB
         Hachhg/1Rbpe/0xTOEmSB/TCZ2ZmNkkUvKYEO0k02q3Ur9FZQjapzYCuLj8hx92o5cen
         LETgLdCUPB3RN2hlWJotTxBeA+R1Gjnp6ClP1s8+HJ6hZuirMBw34YMRBiR/k/8Qwc0/
         wJrRQCcQ950Puk5e2D7nIU0fbHdwg7EI0HY6As7Pn0b/v15qc+prNqjHdf9U31JHvm28
         8wQaOQGRpc7IcIUn4cclT+mt0has7fUzb+7nYUTe0eiQ0rjbVEVzTOw21Tnu/4vZSd7F
         HLSA==
X-Forwarded-Encrypted: i=1; AL+hErH+Kabzxx84pLvAVxcACTDZ1bhEqtXHKQl25axMr1F+tinEWtpaeWkXs4TFYBsScbrp5GsRgod7eEhgYxoglg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdEDq39YyYxhqNFIb/WKkxSxj0NFG8rbnzQx4O7mO2VCOec4H+
	O+3BjrzjIlT9chs66LM3UV8tG/yiSxpIj8Jy3mI6bJIuUNqGcX4hBrCS
X-Gm-Gg: AZFdTZccbkIW0ff+6MsFCxr9Ck53ORrdNtKwEJofn6fQ+JM17v8yuKVkTOmZN5SxQrG
	12lZ5tYrIyVuef+YoPw63BpWjkoSJp3mLcBMbv+DQYp5gF6kFfIdqrSjbOnUo11OsWPdUcdv5/S
	1IZl4o92+051lTuU/Dzb8/eOa0RJiRvFF7584vko4EW4qtaCTxA1kMaxHrRZBypsOAVIrnYAXiq
	yT53/LynkfvNFnQqev7q82tgyWj5C60oJhCB4FVEh+MCBaE8DNioGWAO3G3mo9BKhritzk7jvfr
	GR7oqt3SFdP08tLFY5NYuEwxab3Nk2il7c+yJNnYCDXVmRjQ2f8KFJdS8mk8bL9Cf4bXx0+LY/T
	2CeAfLW5h5eLDpU3/Ri6xvkjto+YiQ2dgtCXQHteHnVXXnyz/W50Du/R20Bnan6NMesDTSXCy26
	YtJth5fkbKviLneDlOB1/ARzmgCnXhRwzWrOCPbV0sIBAMmNhbbM/VImNC8lgyFDdak8e8cBjYa
	vXU9MIuxdKYMqzpT0wgSzsPXsvE3RYNv8BdPvqd2yXy8eE9p/T1u7/Dr9BbrDi1qp2OgpHMZY7g
	NbDsuXvubVxQoXr1iaJmZ2T7sShxkdMHsF+EqnR6F1XgOTUMMOm08GucLZtsGRBzVOIKjf39K5x
	VA95eDQ==
X-Received: by 2002:a05:701a:6948:10b0:1b5:f62f:962c with SMTP id a92af1059eb24-1b8ebfe48fdmr1199667c88.5.1797401491597;
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:31 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: reject malformed passthrough protection scatterlists
Date: Wed, 16 Dec 2026 03:11:03 -0300
Message-ID: <20261216061103.2950294-3-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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
 drivers/target/target_core_transport.c | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343..42c9a79c2 100644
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
