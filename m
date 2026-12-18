Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579387;
	b=P6366ynELLfuWMbx5llLXPzesVjfny85nA1k0a7A7Q43zKl/AbI8At+unU9Ee3Ya+bNe
	 628Ce2OmsoDWzlagXXTJd+3hRTeR+aDyS7bPlgvrWVGNUqCrGPwzIXEsiAFdrNgQscm4q
	 jIL881r5XQeZFKT24HQpCGL6KRhd8zN4l3asEKDVI75XOIWACXyzxSMd4D2q3TuaSdaCd
	 mdzfGfA7tHTN5+aow831RfIq+POFeJXNyivhHntVTXnwGE7CZlGbjUjm5FBjNacgV1e3e
	 5vpoF77oMATQmmXcL691QBCizj75x2ivhzIpR1ZDxMqTxFAYZ9jZ3/ueYoGdEh7cvqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579387;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t3kC6xPSHInAKQPiOA2JDFNUeLFyNO0W8vQSPsL3XF8=;
	b=cManLTA4ZbJghWbzrGFN+OnTIaM2ZSqfymrLN0L4g3yPncolIZscmGfbOT3uQ+0PaWT4
	 psuz8jXGPzBt+RMPuXWTMCQ+82HvKMl87XxNZWrQuulRs4aJnRVMgtgn50KLZN0MqZD2r
	 RusvVD4u4x3xYBNxv/nxRDYQHJlaOYbM6xlOAVtEInrmIfqfdR2Ne9oVa2ZibxjRYLwh3
	 H612yae8dclMHzjlOEaJSbVjfeRR7WNxPlGq/bzlT05dpDPO5YnZLSkWJtj7ozY/w/En6
	 /bg0SYxug+mBf8RL+KtQ+lXr032wH3T0/cXwHEQulK97H3u1Fw3G1IcAJ5n1Ho6Dvaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bGhXv0/9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98586606A32D;
	Fri, 18 Dec 2026 07:36:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGhXv0/9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797579387;
	b=t6wLAc/BPW/JFTM/DDNxwK79o1+yziId1FoOJVZQWpKBsqTfPt8POHuUCe/btJif9dVf
	 SgRHKHvk+5hX5u6ucQ78xBqUHpjx873a6HNuWSswUVFNT6bzpBxgXNJq/ZJMLB/c2pX8u
	 7ti8Pl7NZdcR2iaNSES8T8SruRMTIrNRB4MSC8b8aNs+TPLnZheItkbbnom0MVLptSJlZ
	 VH6L8oGCxgIMbIhIpmq33cwtJse50KthtmJAlkwO7+jIMaKn5ZjQ6nh8NXhz4PP8opTn8
	 WXMAS+Q6YosPweNyrLu+1EC2nP7vmibmi41msTTk3xUozBt4Pyww0wwzMGMKqltESWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797579387;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t3kC6xPSHInAKQPiOA2JDFNUeLFyNO0W8vQSPsL3XF8=;
	b=ECIxDY2lTirOWhcl8N983G1mO/JDsiMy5sniRBDDi70fxsg/ow5MZXSn0Qozj0yWm/Gp
	 FJrCR63A1qeOS3i2AocTeI44EMqT1RchfLKKqfmhJDsvOlAhVjbwckXsLuLlv2VikwSVC
	 uUn72r6YZpUextCG8Vj3ipDg1LwmrsRD/iwPHME+Hx/MqtlGjP4DVlc3ZEn+dqDG2cGU7
	 3bGg2mRLkZVZPJ5xliLcCS+vuhEH9f+HzHOwekgthWvXn1kryqX5vXaZ9myj4ZPBXXdVI
	 4Veq80EryufI8PR75Ms2wxxyW7+DPh/4tvadmayvjVurxKGvzXwJQoBVg9mSCnSSiBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E21E1F000DA;
	Fri, 18 Dec 2026 07:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579387;
	bh=t3kC6xPSHInAKQPiOA2JDFNUeLFyNO0W8vQSPsL3XF8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=bGhXv0/9aoD8WDO6XqDpro60Qg5u+63ehy/FvU1kEuu/1gTVOiophbIGqnNMaUwYX
	 edb7rM5CR/5bVESLh4Bh4r4sPu9TwSoelBwUYIQD/V+d8hsgjdsdILql6wq8j7JnjR
	 UXHvTF8R4P5RV7P2Lm8Fn0ewrbdmlGMCqaJrEocTDV1g83Zl/VAMkOZOxVvwX8O6IS
	 f4GVFMkljf3X0cpwd+oArarCD+aOOzLGxCFHM+l4+I4bdo0cRwDFqMSI8RcLbWyUHz
	 hebxdmL0PYUMLu5HA2rnvVcK1qnO9zX41r0Z/RlywjI7kUqA6aLc8OEeCL4bvkK6tq
	 B/tdJwhLHXw1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 20FFF49666;
	Fri, 18 Dec 2026 07:36:26 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 14:36:26 +0700
Subject: [PATCH] fuse: propagate SB_RDONLY and SB_SYNCHRONOUS to submounts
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
Message-Id: <20261218-kbug-l1979-v1-1-71a7b25d0499@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHniJGsC/yXMTQ5AMBBA4avIrDXRkZS6ilj4mTII0iIS6d0Vy
 2/x3g2OLJODIrrB0smO1yVAxhG0Q730JLgLBkxQSZS5mJqjF7PUmRYGEU2WKt2ZGkKwWTJ8fbO
 y+u2OZqR2fw/g/QN6fG3xbgAAAA==
X-Change-ID: 20261218-kbug-l1979-f222f7369dfa
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Max Reitz <mreitz@redhat.com>, fuse-devel@lists.linux.dev, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579385; l=3374;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=2jNIELDuVxf9j7sPr+TuthU2LC4yKfkEmyBjGLvZViA=;
 b=8qJmag7fqY7PWNmxiJ7wJZjk3fA/sY0s97y69EUeT37WkOHVpZAHM1YPXkcb1qmszxgwuQtwo
 x8M8uNxrI/tDCPzecUJ4RCDDzxPOOzEtn5od0qaNHYwNOGoKp/wpqxq
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

Submount superblocks are created from an fs_context with no sb_flags,
and fuse_fill_super_submount() copies only SB_POSIXACL from the parent
superblock. So the "ro" and "sync" options of a virtiofs mount are lost
on the superblock of an automounted FUSE_ATTR_SUBMOUNT directory
(e.g. a virtiofs export containing another host mount):

 - with -o sync, writes below the submount are not followed by
   FUSE_FSYNC as they are on the root mount;
 - a submount of a read-only superblock is writable unless the parent
   mount is read-only as well: automounts inherit the mount flags of
   the parent mount, but not the flags of its superblock.

Copy SB_RDONLY and SB_SYNCHRONOUS from the parent superblock too. NFS
does the same for its automounts since commit 8675c69816e4 ("NFS:
Automounted filesystems should inherit ro,noexec,nodev,sync flags").

Reproducer, with virtiofsd 1.10.0 started with --announce-submounts and
an export containing a nested mount:

  host# mount -t tmpfs none /export
  host# mkdir /export/child
  host# mount -t tmpfs none /export/child
  guest# mount -t virtiofs -o sync <tag> /mnt
  guest# ls /mnt/child
  guest# grep virtiofs /proc/mounts
  <tag> /mnt virtiofs rw,sync,relatime 0 0
  none /mnt/child virtiofs rw,relatime 0 0

  guest# mount -t virtiofs -o ro <tag> /mnt
  guest# mount -o remount,bind,rw /mnt
  guest# touch /mnt/file
  touch: /mnt/file: Read-only file system
  guest# touch /mnt/child/file		# succeeds

With the fix, the submount is mounted sync, and 20 4k writes to a file
below it are followed by 20 fsyncs on the host instead of none, as on
the root mount. The second touch fails with EROFS. Tested on v7.4-rc7
in a QEMU guest.

Found by a static analysis tool.

Fixes: bf109c64040f ("fuse: implement crossmounts")
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
A submount created under a read-only superblock now needs a superblock
remount ("mount -o remount,rw") to become writable. A per-mount
"remount,bind,rw" was enough before. I can drop SB_RDONLY and keep
SB_SYNCHRONOUS if that is not wanted.
Existing submounts still do not follow a later remount of the parent,
as with NFS.
The fsync counts are from strace of virtiofsd. With --cache=never there
are no fsyncs even on the root mount, with or without the patch.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): fs/fuse/inode.o
  fs/fuse/virtio_fs.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 fs/fuse/inode.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index b93a43a09636..350f0af313cc 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -1760,7 +1760,8 @@ static int fuse_fill_super_submount(struct super_block *sb,
 	WARN_ON(sb->s_bdi != &noop_backing_dev_info);
 	sb->s_bdi = bdi_get(parent_sb->s_bdi);
 
-	sb->s_flags |= parent_sb->s_flags & SB_POSIXACL;
+	sb->s_flags |= parent_sb->s_flags &
+		       (SB_RDONLY | SB_SYNCHRONOUS | SB_POSIXACL);
 
 	sb->s_xattr = parent_sb->s_xattr;
 	sb->s_export_op = parent_sb->s_export_op;

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261218-kbug-l1979-f222f7369dfa

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


