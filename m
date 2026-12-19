Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797655991;
	b=DIvvrFgGTXPY/pL7ZOCGPUuuHmBcs7KMZ/AdJww7nBJvpJadCUJjO2R8iNmCNYTlUr4+
	 Ce8A7KxZAES8arJxyYdU/dowfvaF5GSGUniitw25h6rFSOgQwysz7Me+FRGudNPfyxBuJ
	 qkMORMULbtVs4JiXL3jyfll6k7CvDJsXQ11rQDQbuPmweVW40nMUSzTvsS8O6YHs74/KO
	 8tmNXU2ngpG1vVTc+r936eERekKO1lYwsiDecR/J/onAEug8WNOLNds/GGxNAfjb3UELt
	 FJHqXK/D+FjpGIFxzATzVztUkIUsxzLGZGuaidg1CSqQ33yg9FdCSIcJqm86eqzBLhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655991;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tktuR6a0yHj3o3+JAqe7Prx9mBeskxJmZgFGr3c4zKI=;
	b=LEetWTJPgOJwzKI6kJijC6SvQxwQ2JfcH7ibjm027s5dmfKg7CrhAyKNxkMBf01MOnbI
	 BwyochS7VO5QVq0ofCAD2CQIxanqwDxqF3XCbwZC1Vykfff9W8TzrOivhC3/tuUB2Ovf2
	 utgPqagD0Pj8/zny8yCnsrbF+IyPPvO5KkBt0qSM5dAX0WyGacMDku7jCeOAQa10U7coi
	 W33LsNF9YyloiYeAaWCY0O43hzMbnAgu2nWVgTU/9OLoqSAS/oHVXV8QKVMPE9m4u4MMm
	 93kUvSN9F+ZZADoS0DgtYlT7NN8weYrSfzGTiu7mEmgPUvY6fvVYazujhpgm+op3/nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAc5+Bud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85076606A32D;
	Sat, 19 Dec 2026 04:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAc5+Bud
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797655991;
	b=Txg7nwaxxiUns8wYMT/M05lgU2RHcGZ1vwuVzpcNaT3Aus+976PKXX2+9AE9KxyZrQ+g
	 01S5i22qPIWhTcuMezeLprkn9rb0x0AF6Y8FTZHlcKT5dJxCL6QoGffpAGrQZ1gYLIRww
	 EAwYJAEIXRutTKU7H21l+YLUu8p+JcjCaGsTwWaFXg1p6njUc4xpB9m4uDwpPqhbkdfpl
	 67AtiQ8DIHpEFwWV6v27BPGyf4jG+qshszSF+VKARgSPx6pG0PO+Fxs41UWxQ297cI8gR
	 PJoEnMUmIfYLX2a2DoYPcbMFKmdoj/u3v58mgdPJljrRwlqNEHB7NKDmhl8aSIKl5WA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797655991;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tktuR6a0yHj3o3+JAqe7Prx9mBeskxJmZgFGr3c4zKI=;
	b=C/y2xSwzWJkAZr/tZwhe9zotMhtvgajvAAVgN5rgVbYI+oaLrWsdu0R2lqtqMyQ0aeNs
	 366cbj1WLA1oXVU99RFn0VlNPBXTvkr2l5C1whndqTEZUlqO1BpebiM81MZGscWmojEGX
	 aB0k5LsmdS425lywNhwqjh4g8FaeGBCA0naAse53wc2FqfbAlNI7VtEELM0Wqas//NhBx
	 lkZYdIkeiWbjZ4w6d7YRGr+c2zov1Kktyl3JiqykGfb9ftX4oMbsZZ8PlZ2BrRGA9YHEg
	 tlZv4FycNCraj/4KL9PzxSf+Sl9DbVutn1s1aX9vjRW1Sj4ESPb7/6Vi7Wa6kSabQhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 73E9E1F000D9;
	Sat, 19 Dec 2026 04:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655991;
	bh=tktuR6a0yHj3o3+JAqe7Prx9mBeskxJmZgFGr3c4zKI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ZAc5+BuddoY5wPgu1oP6Ml+QuYASORXhsA9Zh7ugpQpBFeij28knrkYS08w8P8XK3
	 jkupbEDx2FuriCiXnvJWKM9zyohJp9RMKLCmn5N/MMfOJKfYs4Ph6LdkBLSMvzdG+9
	 x84anILDTGo/hqEzXCJ+pO9T2FnxbowKbzb2IbYfHYEXR3U/2qSwTDyRPzcSxj3ExG
	 DmPh4rrfa6hE/ZBLizU+7d+4rxoIpxA3MDZt6MPKpm9c3q60eS0EMKDvoUgZphKLx4
	 HW6Z3ppTpQqE4daRsPjYz/eBBaH1NQkD3KZM2GRXB6f8Yib5WeTI/db7m2q1BugaNZ
	 U9zUnBTckPIdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D3A45556C5;
	Sat, 19 Dec 2026 04:53:09 +0000 (UTC)
From: Samridh via B4 Relay <devnull+samridh.modal.com@kernel.org>
Date: Fri, 18 Dec 2026 23:52:49 -0500
Subject: [PATCH] virtiofs: wait for pending release requests on submount
 unmount
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-samridh-virtiofs-submount-release-v1-1-ae2e196b38a3@modal.com>
X-B4-Tracking: v=1; b=H4sIAKENJmsC/yXNSw6DMAxF0a0gj2uJRKW/rVQMAjbFVUkqO6BKi
 L2TtsMzePetYKzCBrdqBeVFTFIscIcK+jHEB6NQMfjan5x3F7QwqdCIi2iWNBja3E1pjhmVXxy
 MsaPaEzXhenZHKJ238iCf38e9/btsntznbxi2bQfJsjaqhQAAAA==
X-Change-ID: 20261218-samridh-virtiofs-submount-release-bd02dd5a9714
To: Miklos Szeredi <miklos@szeredi.hu>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Greg Kurz <gkurz@redhat.com>, Zhihao Cheng <chengzhihao1@huawei.com>, 
 fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org, 
 Samridh <samridh@modal.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797655989; l=3228;
 i=samridh@modal.com; s=20261208; h=from:subject:message-id;
 bh=SI34Kmx5+z2gBnbpIVqFPtdsiX+bl2Pe/F01t5VT2J4=;
 b=CvhzQEbY93aIpwb1nBN76vakKDTcRybFcMRbUM5iwwEHL4Y2EqgjbhEw5EfkTZiwWG45sfueW
 Ml8NppLC0uWDw8YUHLL2h7jaJ835TaOJ0i2Ihu2rroBTDp7zvMNcd2S
X-Developer-Key: i=samridh@modal.com; a=ed25519;
 pk=I3ItLRmIPxYynrapgTe5NRG+jJC28D50c6S+4At2r4I=
X-Endpoint-Received: by B4 Relay for samridh@modal.com/20261208 with
 auth_id=1789
X-Original-From: Samridh <samridh@modal.com>
Reply-To: samridh@modal.com
Content-Transfer-Encoding: 7bit

From: Samridh <samridh@modal.com>

iput() called from fuse_release_end() can Oops if the super block has
already been destroyed. Only the last mount of a connection waits for
its requests before shutdown, so release requests on virtiofs are
synchronous at close.

Readahead holds its own reference to the fuse_file, though. If the file
is closed while readahead is in flight, fuse_readpages_end() drops the
last reference and an asynchronous release is sent. Nothing waits for
it when a submount is unmounted. The READ reply can also arrive after
the unmount and fault.

Count the release requests holding an inode of each fuse_mount and make
the unmount of any mount but the last wait for them.

I wrote this patch with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Fixes: bf109c64040f ("fuse: implement crossmounts")
Cc: stable@vger.kernel.org
Signed-off-by: Samridh <samridh@modal.com>
---
 fs/fuse/file.c   | 5 +++++
 fs/fuse/fuse_i.h | 3 +++
 fs/fuse/inode.c  | 9 +++++++++
 3 files changed, 17 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index f20982e2aa37..45a6eb0707e6 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -97,9 +97,12 @@ static struct fuse_file *fuse_file_get(struct fuse_file *ff)
 static void fuse_release_end(struct fuse_args *args, int error)
 {
 	struct fuse_release_args *ra = container_of(args, typeof(*ra), args);
+	struct fuse_mount *fm = ra->inode ? get_fuse_mount(ra->inode) : NULL;
 
 	iput(ra->inode);
 	kfree(ra);
+	if (fm && atomic_dec_and_test(&fm->num_release))
+		wake_up_var(&fm->num_release);
 }
 
 static void fuse_file_put(struct fuse_file *ff, bool sync)
@@ -356,6 +359,8 @@ static void fuse_prepare_release(struct fuse_inode *fi, struct fuse_file *ff,
 	 * synchronous, so we are fine with not doing igrab() here.
 	 */
 	ra->inode = sync ? NULL : igrab(&fi->inode);
+	if (ra->inode)
+		atomic_inc(&get_fuse_mount(ra->inode)->num_release);
 }
 
 void fuse_file_release(struct inode *inode, struct fuse_file *ff,
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index f741c31ea56e..0227184ddf6d 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -850,6 +850,9 @@ struct fuse_mount {
 	/* Entry on fc->mounts */
 	struct list_head fc_entry;
 	struct rcu_head rcu;
+
+	/* Number of release requests still holding an inode of this mount */
+	atomic_t num_release;
 };
 
 /*
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index aad3e3a10703..dadc88d98a1a 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -2089,6 +2089,15 @@ bool fuse_mount_remove(struct fuse_mount *fm)
 		last = true;
 	up_write(&fc->killsb);
 
+	/*
+	 * The last mount aborts the connection and waits for all requests.
+	 * Any other mount must still wait for the release requests holding one
+	 * of its inodes, e.g. those that readahead delayed past close.
+	 */
+	if (!last)
+		wait_var_event(&fm->num_release,
+			       !atomic_read_acquire(&fm->num_release));
+
 	return last;
 }
 EXPORT_SYMBOL_GPL(fuse_mount_remove);

---
base-commit: ea21efc2291b39657a3482141d80f35f306257e2
change-id: 20261218-samridh-virtiofs-submount-release-bd02dd5a9714

Best regards,
--  
Samridh <samridh@modal.com>


