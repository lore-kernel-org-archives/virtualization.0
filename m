Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822500;
	b=ySSlf3t49Z1RYQH/zaNjv6CdVnPAXV6V66BhaKZPuuDDS/rjcqHQupe7ftkIiuUodE2y
	 TFHJrcwB+MRty+WsabcjjlscZL+DDP8Iq3PVoyJXWtM2PR1Wjh1Qima39FofY0t+XrRE8
	 k7rIz9Nl8C0DIjObRwM/lcD6VBrf/fI79zoCA1hU389lxNJNuuNhRbtXDDIl38E8dYTJF
	 fzI77o6rZ+OA6+hrRae6XLS/N9rLtY0b2XrPHNgvIjrcpJtvWHdQmqbvNyg6w7RK408NR
	 gGGxvOpj0JvOFLXg6ydSfhZTl6fdJHVueb0bhJ9TtDvRpg2mIan4AZ72+NuVz3dWZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X9BY1RHQ8/JdMVZxrWs799c0iqkq0sxIsQ1yI8STmEU=;
	b=zmeUN2ileRKX1H1BUNR4R5Vk5OictH/1q/wsuv+uVcGftb9D/Vo0qOTO7s+iTVgJQr0q
	 veuK4gBJF85IApnfNeChpCfYEqbnn42jwOcB0vprR4E0A/68jCDSIdiCBykIuLkAlhXQ7
	 QFnhXTz5k3MXezme1jPB5n+9WIwTD7eFfCKOuRWA8vbzq/36MJ7XPO4q0+FYJpc9Ct6j2
	 YfoLlkAbWa0JLYRu9wywvLp91ANEeFFse7bQJAlxhvW9ZEapnEr0JLzpBWZl8K2jYd6I8
	 qFTA0ul3xZUy+tfqajKYOFZLB9BQUroKbCZfbei/yFD29yxSuDOYziHj738kghrmhJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNsmMfDn;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E468606A69B
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E468606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNsmMfDn
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f37c79b2so8399707b3.1
        for <virtualization@lists.linux.dev>; Sun, 20 Dec 2026 19:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822499; x=1798427299; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9BY1RHQ8/JdMVZxrWs799c0iqkq0sxIsQ1yI8STmEU=;
        b=CNsmMfDniSPd4O11iLueaikF99x+LpmTOgsFTm/jVEwmJg74Pt05vIzd/BdUnkvGJq
         2PP/dGCeKxLN2PuOAAV0+6QTxtW1ydAvkcF4pk8xrIH7FO1L4UIA9GXAWDYNm4zik+L8
         Mi9Fn9EukvsCxvipEAn6EkTh1fIJu49gjXxuJFuWByBwywF63lSZvp5SAkvaBMx99jIT
         9FtDEFneRWoCByzwnaODlhWPCie17rrTLnLxXL3U7QeNRsnNNH07m70zluzxo0C/QasE
         gHRlUjuyV26vDgl0YDZBFqM+W1wBt/6hI9wN1CZNnbrqtDJ/N+CLeA8nrKaflPYySJEp
         LMzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822499; x=1798427299;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9BY1RHQ8/JdMVZxrWs799c0iqkq0sxIsQ1yI8STmEU=;
        b=hlI5BwvcuNNuBrEDFjrPV0xobjoO24ESgEPuToNAPT0AOiqGGO4oLboz74tMoC7d5m
         i51mXLYJPBUfRJL5HiOCctf1xtUu4HbdSofzTs/BXa/EsHwXHtrfbfDxlIUowFdkBvFs
         XCCGs0PFHSFBaZgZXHRlFKl0nnEC4zj61Wp5QtmwZyU1HlerFA5Bh3UDSbm3ySrvyOOw
         RTr4iTFbcQO1/niz0eIpZNDMUyvHBmhD89meFvlIe+nu5tkYjSly5Wkl+578qbPTcJ36
         1KNOCkmAcgP4L7WUdlAPnbwrcBMMrqUDjVL27hi1pb8sp4kiOaHdLAlLTV0boCTEcnlT
         TkuQ==
X-Forwarded-Encrypted: i=1; AL+hErEHWPF6DOPW7n/JPOyfoSC/2xLaZ5G55H8yVyytvQTatKj5hoS6pcBP6Ricdzu6KNHyra59IPx+VeA6UtGidQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE4+J+ML3fcFF4aJZdMZ6v2LZhwVdSPhz9gC60vrBKxc0Q6RxvV
	2KkgxOQecjXNvBdA85zXJXEzIbaUL3+97zhapc51DHEUyI3Q+sCPAzHk
X-Gm-Gg: AZFdTZf5AZlKfKbBli8ezwi301RyIFAiyFy4GDa9rhA7AGpcdB68ihn2jx+JwdrWxWx
	C3rc5vU0z7y49yCUNGsqVcXA12aXfyq13CSLNg71KAN031mCg7RRa7MgzkswQyl/L8xX77f4cxS
	KnzVCaXh9Ij2Y29dbbYoIpXh5fbHLVg+/vZt+iHwkLoN6Luub9oIVlqU3yikRf8qpM++avUlDy9
	TBlxR++l1V063I5D0dwz0l5IEKz8FCkrboVXE2xh0ODOmfeLZz6fsY+HeKjYtzqejFa5OfGVirm
	KPh7E2RM/edqXLtcTAkShVw3HWRM0q53qSUAg2GODZdglWOqMNh0XEEVaKMJtLHZHqakHi9foi5
	YyTgKo8vkpHU37Y94LeU7jrayro2hG/I49288IDsBaeelZaQDLQBrsy3CHi2uu8f9ogB0L+We2o
	g1JHxTJZ6eDukb85wIGWLHcdi+LMhCTBJqCSkbQD9mF5WkuFXj0v6rA4XYck5oeqahb0J001Xk8
	E0P8bhQ1kc0eFk1lEieMYjbnqTQnntioS0zLXqN++whmnSu+Xgk+DkV9KO0XrVCMoA3aqEv/WqD
	JorzZ1nbcoNSKycYvEEydcswDmMMpRpXqpztMUWaGlW8pjrfSFdV39Q6RZDsCrTZr/NVFkXY4AU
	s93mECQ==
X-Received: by 2002:a05:690c:c3c1:b0:8b8:f9a5:5987 with SMTP id 00721157ae682-8b8f9a568admr5629707b3.20.1797822499457;
        Sun, 20 Dec 2026 19:08:19 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm21710217b3.39.2026.12.20.19.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:19 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Dragos Tatulea <dtatulea@nvidia.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] vdpa/mlx5: Fix the map length for a direct MR that ends at 2^64
Date: Mon, 21 Dec 2026 03:08:17 +0000
Message-ID: <20261221030817.2624136-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

add_direct_chain() sets mr->end, the exclusive end of a direct MR, to
st + sz. For the last direct MR of a region that ends at IOVA 2^64 this
wraps to 0. map_end() then returns 0 for every map in that MR, so
maplen() measures from map_start() to 2^64. For every map but the last
one that is longer than the map's part of the MR.

The fill loop of map_direct_mr() therefore takes the first map to run
to the end of the MR. It fills every remaining scatterlist entry from
the memory that physically follows the first overlap and never reaches
the later maps. Where those maps are not backed by physically
consecutive pages, their entries name pages that vhost-vdpa need not
have pinned for those IOVAs. The driver DMA-maps them and, if the KLM
count fits the limit, writes them into the MTT of the CREATE_MKEY
command. Whether the device then accesses memory through them is not
known. The maps come from the process that owns the vhost-vdpa file
descriptor, normally the VMM.

Compute the overlap with an inclusive last address,
min(map->last, mr->end - 1), and add one only when the length is
computed. This also corrects the length of a map that itself ends at
2^64 in the earlier direct MRs of its chain.

The change passed a before/after KUnit run of the driver's own
add_direct_chain(), map_direct_mr() and fill_create_direct_mr() in a
QEMU guest on the vhost linux-next head, with a fake DMA device and no
firmware command sent. With two maps that end at 2^64 on pages that are
not consecutive, in an 8 KiB and in a 1 GiB region, 1 of 2 and 262143
of 262144 entries were wrong before and none after. The same maps
ending 1 GiB lower were right in both. Not run on mlx5 hardware.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 94abbccdf291 ("vdpa/mlx5: Add shared memory registration code")
Cc: stable@vger.kernel.org
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
This is for the vhost tree.

This patch does not by itself make a map that ends at 2^64 work. For
such a map create_indirect_key() asks for a KLM mkey with start_addr +
len == 2^64, for a single 4 KiB map at the top start_addr
0xfffffffffffff000 and len 0x1000. Dragos, does firmware create such a
key, and does a virtqueue translate addresses up to 2^64 - 1 through
it? If not, mlx5_vdpa could report a smaller range through
.get_iova_range, which it does not have today; I can send that as a
separate patch.

The test code and the logs are available on request.

 drivers/vdpa/mlx5/core/mr.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/vdpa/mlx5/core/mr.c b/drivers/vdpa/mlx5/core/mr.c
index d902f7ee9..437198faf 100644
--- a/drivers/vdpa/mlx5/core/mr.c
+++ b/drivers/vdpa/mlx5/core/mr.c
@@ -120,14 +120,14 @@ static u64 map_start(struct vhost_iotlb_map *map, struct mlx5_vdpa_direct_mr *mr
 	return max_t(u64, map->start, mr->start);
 }
 
-static u64 map_end(struct vhost_iotlb_map *map, struct mlx5_vdpa_direct_mr *mr)
+static u64 map_last(struct vhost_iotlb_map *map, struct mlx5_vdpa_direct_mr *mr)
 {
-	return min_t(u64, map->last + 1, mr->end);
+	return min_t(u64, map->last, mr->end - 1);
 }
 
 static u64 maplen(struct vhost_iotlb_map *map, struct mlx5_vdpa_direct_mr *mr)
 {
-	return map_end(map, mr) - map_start(map, mr);
+	return map_last(map, mr) - map_start(map, mr) + 1;
 }
 
 #define MLX5_VDPA_INVALID_START_ADDR ((u64)-1)

base-commit: c0f021db1b769f90eab75dfee49010a09b4c5fcc
-- 
2.43.0

