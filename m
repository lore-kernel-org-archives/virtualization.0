Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310358;
	b=B7tvg31SxBwHHEN83O8Akek7ZKbeM8eZKDzxiFMXGqryoe1BJq5X6ScJtMSH/QP4y5HH
	 LvQXtX6FBfc95LjTiTkEZDuYStkPADcL6tdIsiT3O8KcngqIh53jhThZck9EG+SDTJs4O
	 6nqzqQzUtHmUMhYIV44QfMjJBvHl2PSICBdYbmxpek1yhJUYAhUNt17O2PDqz6GXlJW07
	 ioEYeZA6H3gwCxZ0oclZigzD46/fgpPUZi3jVICVUbFGO3Jj13Fa1huCKVxMGx7V+/uyk
	 siSduPu3HEubIkLmdt1AUI/berBLIt8cAWGH2nSK2UaBTZqQcYOsyVcea2eW2pVZmMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0Fnfmuj9JtVQZVUe6qBrBEmO9SGdyoRUpez3oqrbkJE=;
	b=QftDMtQI9f4MgtIbY+Bz4TL08OQxyr0TXyUhKVxLWLfuxnaeYdbeogHU4Zjt4qvZRz7+
	 yLXFQDYoB5hCbw8Om0vMJiuVTGs8cdbweIM0zg2z9ir9Uu9cEbGCaln8XV3ni96UcVSho
	 kY+GcKJbV1V7j5y1eKhQOhgHdmKFyD5U6382jRVfhlcgNWVXLi2OCbD/UseyvwrzH1wzr
	 DRm4M+Dq7NorqSXgpyZPuekk42nndjyTyjcj127GQJX7wcbjD9S4ZA1yrl5shX8K/U5Ba
	 oBQN97jL0j+MJ316G4Fm7s/7AS4v0VBY9D7Icv1uI0B2sxcvtZ7oe8H+F0i6dlT+odQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3O6B1FT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAEB606A338
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 15:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3O6B1FT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365F51F000C1;
	Thu,  3 Dec 2026 15:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310358;
	bh=0Fnfmuj9JtVQZVUe6qBrBEmO9SGdyoRUpez3oqrbkJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a3O6B1FT9YJ70rPMOnRWpGxv7qZPo1DBis3mhlG1E5trLMkA1s757KVtWZZvDHzxo
	 OwQHOLHAr6NiYsYiboIh8bhZDoW2MNdLm9uMrPcLfieVrMTxJh/qBgkplzCYZRL+3h
	 AGOW39WQRpmansYA7IqjAHbGSYLzhNFuaGHrAFoyba98m4S2NkNSDYOLmyY7n/10PI
	 DTeWfbcJB/N1328FoIMT0t5upjy05hOKUMrCQsTPL1yUW7IvsB6yJkB0sPTZcPZiMh
	 KxMHMR/Kqxu8m0XIg2JpjooHu5TQw9NUWfNzWrEUmyDpttEIKy+fpg5n/dzt97HVqX
	 dyMQGqRN4zWFA==
Message-ID: <sashiko-outbox-248058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 04/14] virtio: Expose generic device
 capability operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahar Shitrit" <shshitrit@nvidia.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202150502.3350030-5-shshitrit@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
 <20261202150502.3350030-5-shshitrit@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:05:57 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio: duplicated capability command logic in
  virtio_admin_commands.c
--

commit 433f36930ddca8a1d9168aa95c377a032729ab34
Author: Daniel Jurgens <danielj@nvidia.com>

virtio: Expose generic device capability operations

This commit adds generic helpers in virtio_admin_commands.c and
virtio_admin.h to query capability ID lists and get or set device
capabilities via admin commands, and expands the supported_caps bitmap in
struct virtio_admin_cmd_query_cap_id_result to cover up to
VIRTIO_ADMIN_MAX_CAP.

> diff --git a/drivers/virtio/virtio_admin_commands.c b/drivers/virtio/virt=
io_admin_commands.c
> new file mode 100644
> index 0000000000000..d4bf8c48e1d91
> --- /dev/null
> +++ b/drivers/virtio/virtio_admin_commands.c
> @@ -0,0 +1,100 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +#include <linux/module.h>
> +#include <linux/types.h>
> +#include <linux/slab.h>
> +#include <linux/virtio.h>
> +#include <linux/virtio_config.h>
> +#include <linux/virtio_admin.h>
> +#include <linux/overflow.h>
> +#include <uapi/linux/virtio_pci.h>
> +
> +int virtio_admin_cap_id_list_query(struct virtio_device *vdev,
> +				   struct virtio_admin_cmd_query_cap_id_result *data)
> +{
> +	struct virtio_admin_cmd cmd =3D {};
> +	struct scatterlist result_sg;
> +
> +	if (!vdev->config->admin_cmd_exec)
> +		return -EOPNOTSUPP;
> +
> +	sg_init_one(&result_sg, data, sizeof(*data));
> +	cmd.opcode =3D cpu_to_le16(VIRTIO_ADMIN_CMD_CAP_ID_LIST_QUERY);
> +	cmd.group_type =3D cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
> +	cmd.result_sg =3D &result_sg;
> +
> +	return vdev->config->admin_cmd_exec(vdev, &cmd);
> +}
> +EXPORT_SYMBOL_GPL(virtio_admin_cap_id_list_query);
> +
> +int virtio_admin_cap_get(struct virtio_device *vdev,
> +			 u16 id,
> +			 void *caps,
> +			 size_t cap_size)
> +{
> +	struct virtio_admin_cmd_cap_get_data *data;
> +	struct virtio_admin_cmd cmd =3D {};
> +	struct scatterlist result_sg;
> +	struct scatterlist data_sg;
> +	int err;
> +
> +	if (!vdev->config->admin_cmd_exec)
> +		return -EOPNOTSUPP;
> +
> +	data =3D kzalloc_obj(*data);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->id =3D cpu_to_le16(id);
> +	sg_init_one(&data_sg, data, sizeof(*data));
> +	sg_init_one(&result_sg, caps, cap_size);
> +	cmd.opcode =3D cpu_to_le16(VIRTIO_ADMIN_CMD_DEVICE_CAP_GET);
> +	cmd.group_type =3D cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
> +	cmd.data_sg =3D &data_sg;
> +	cmd.result_sg =3D &result_sg;
> +
> +	err =3D vdev->config->admin_cmd_exec(vdev, &cmd);
> +	kfree(data);
> +
> +	return err;
> +}
> +EXPORT_SYMBOL_GPL(virtio_admin_cap_get);
> +
> +int virtio_admin_cap_set(struct virtio_device *vdev,
> +			 u16 id,
> +			 const void *caps,
> +			 size_t cap_size)
> +{
> +	struct virtio_admin_cmd_cap_set_data *data;
> +	struct virtio_admin_cmd cmd =3D {};
> +	struct scatterlist data_sg;
> +	size_t data_size;
> +	int err;
> +
> +	if (!vdev->config->admin_cmd_exec)
> +		return -EOPNOTSUPP;
> +
> +	if (check_add_overflow(sizeof(*data), cap_size, &data_size))
> +		return -EOVERFLOW;
> +
> +	data =3D kzalloc(data_size, GFP_KERNEL);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->id =3D cpu_to_le16(id);
> +	memcpy(data->cap_specific_data, caps, cap_size);
> +	sg_init_one(&data_sg, data, data_size);
> +	cmd.opcode =3D cpu_to_le16(VIRTIO_ADMIN_CMD_DRIVER_CAP_SET);
> +	cmd.group_type =3D cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
> +	cmd.data_sg =3D &data_sg;
> +	cmd.result_sg =3D NULL;
> +
> +	err =3D vdev->config->admin_cmd_exec(vdev, &cmd);
> +	kfree(data);
> +
> +	return err;
> +}
> +EXPORT_SYMBOL_GPL(virtio_admin_cap_set);

[Severity: Low]
This isn't a bug, but could virtio_pci_admin_cmd_cap_init() and
virtio_pci_admin_cmd_dev_parts_objects_enable() in
drivers/virtio/virtio_pci_modern.c be converted to use
virtio_admin_cap_id_list_query(), virtio_cap_in_list(),
virtio_admin_cap_get(), and virtio_admin_cap_set()?

Both virtio_pci_config_ops and virtio_pci_config_nodev_ops already wire
admin_cmd_exec to vp_modern_admin_cmd_exec(), so leaving the open-coded
scatterlist setup and VIRTIO_ADMIN_CMD_CAP_ID_LIST_QUERY,
VIRTIO_ADMIN_CMD_DEVICE_CAP_GET, and VIRTIO_ADMIN_CMD_DRIVER_CAP_SET
calls in virtio_pci_modern.c duplicates these helpers:

drivers/virtio/virtio_pci_modern.c:virtio_pci_admin_cmd_dev_parts_objects_e=
nable() {
	...
	get_data->id =3D cpu_to_le16(VIRTIO_DEV_PARTS_CAP);
	sg_init_one(&data_sg, get_data, sizeof(*get_data));
	sg_init_one(&result_sg, result, sizeof(*result));
	cmd.opcode =3D cpu_to_le16(VIRTIO_ADMIN_CMD_DEVICE_CAP_GET);
	cmd.group_type =3D cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
	cmd.data_sg =3D &data_sg;
	cmd.result_sg =3D &result_sg;
	ret =3D vp_modern_admin_cmd_exec(virtio_dev, &cmd);
	...
}

drivers/virtio/virtio_pci_modern.c:virtio_pci_admin_cmd_cap_init() {
	...
	sg_init_one(&result_sg, data, sizeof(*data));
	cmd.opcode =3D cpu_to_le16(VIRTIO_ADMIN_CMD_CAP_ID_LIST_QUERY);
	cmd.group_type =3D cpu_to_le16(VIRTIO_ADMIN_GROUP_TYPE_SELF);
	cmd.result_sg =3D &result_sg;

	ret =3D vp_modern_admin_cmd_exec(virtio_dev, &cmd);
	...
}

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202150502.3350=
030-1-shshitrit@nvidia.com?part=3D4
